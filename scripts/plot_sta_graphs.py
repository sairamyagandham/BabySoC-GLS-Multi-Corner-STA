import csv
import matplotlib.pyplot as plt

def load_csv(path):
    corners, setup, hold, wns, tns = [], [], [], [], []
    with open(path) as f:
        for row in csv.DictReader(f):
            corners.append(row["Corner"])
            setup.append(float(row["Worst_Setup_Slack"]))
            hold.append(float(row["Worst_Hold_Slack"]))
            wns.append(float(row["WNS"]))
            tns.append(float(row["TNS"]))
    return corners, setup, hold, wns, tns

c_ref, s_ref, h_ref, w_ref, t_ref = load_csv("results/ref_results.csv")
c_cus, s_cus, h_cus, w_cus, t_cus = load_csv("results/custom_results.csv")
x = list(range(len(c_ref)))

plots = [
    ("Worst Setup Slack vs Corner", "Worst Setup Slack (ns)", s_ref, s_cus, "images/plot_setup_slack.png"),
    ("Worst Hold Slack vs Corner",  "Worst Hold Slack (ns)",  h_ref, h_cus, "images/plot_hold_slack.png"),
    ("Worst Negative Slack (WNS) vs Corner", "WNS (ns)",      w_ref, w_cus, "images/plot_wns.png"),
    ("Total Negative Slack (TNS) vs Corner", "TNS (ns)",      t_ref, t_cus, "images/plot_tns.png"),
]

for title, ylabel, y_ref, y_cus, out_file in plots:
    plt.figure(figsize=(11, 5))
    plt.plot(x, y_ref, marker="o", label="Reference (10.00 ns, 0 unc.)")
    plt.plot(x, y_cus, marker="s", linestyle="--", label="Custom (10.75 ns, 0.20/0.02 ns unc.)")
    plt.axhline(0, color="gray", linestyle=":", linewidth=1)
    plt.title(title)
    plt.ylabel(ylabel)
    plt.xticks(x, c_ref, rotation=45, ha="right")
    plt.grid(True, linestyle="--", alpha=0.5)
    plt.legend()
    plt.tight_layout()
    plt.savefig(out_file, dpi=150)
    plt.close()
    print("Saved", out_file)
