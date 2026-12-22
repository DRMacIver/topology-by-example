"""Finite T₀ witnesses data and checks."""

from __future__ import annotations

from dataclasses import dataclass, field
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).parent))
import finite_t0_certificates as cert  # noqa: E402

sys.set_int_max_str_digits(0)

ROOT = Path(__file__).resolve().parents[1]
OUT_DIR = ROOT / "lean" / "TopologyByExample" / "Slices" / "FiniteT0" / "Witnesses"
MODULE = "TopologyByExample.Slices.FiniteT0.Witnesses"
WIDTH = 100
LIMB_BITS = 200
BATCH_COST = 100000  # rough kernel cost per batch module (see `Emitted.cost`)

PROJECTED = (
    "discrete", "indiscrete", "empty", "size-one", "almost-discrete",
    "uniquely-homogeneous", "rigid", "abelian-homeomorphism-group", "normal",
    "completely-normal", "semiregular", "extremally-disconnected", "dim-at-most-one",
    "connected", "hereditarily-connected", "hyperconnected", "ultraconnected",
    "biconnected", "has-dispersion-point", "fixed-point-property",
    "homeomorphism-fixed-point-property", "h-space", "euler-characteristic-zero",
)
BIT = {p: i for i, p in enumerate(PROJECTED)}


Order = tuple[int, ...]


# ---------------------------------------------------------------- witness data

# One witness per line, continued on indented lines: the word of its projected row (bit `i` is
# coordinate `i` of PROJECTED), its name in the study's reports, its number of points, and for
# each point (labelled along a linear extension) the points it covers, separated by `/`.
WITNESS_DATA = """
0 search-9.json#186 9 /////0.1/0.1/2.3.4/2.3.4
128 doubled-rigid-projective-plane-plus-point 100 //0.1//0.3/1.3/2.4.5///7.8//7.10/8.10/9.11.12//0.
    14//14.16/1.16/2.15.17.18///20.21///23.24//23.26/20.26/21.24/22.25.27.28.29///31.32//31.34/20.3
    2/21.34/22.33.35.36.37/23.31/7.32/8.24/9.25.33.39.40.41/14.26/3.34/4.15.27.35.39.43.44/10.16/11
    .17.28.36.40.43.46/5.12.18.29.37.41.44.46/6///50.51//50.53/51.53/52.54.55///57.58//57.60/58.60/
    59.61.62//50.64//64.66/51.66/52.65.67.68///70.71///73.74//73.76/70.76/71.74/72.75.77.78.79///81
    .82//81.84/70.82/71.84/72.83.85.86.87/73.81/57.82/58.74/59.75.83.89.90.91/64.76/53.84/54.65.77.
    85.89.93.94/60.66/61.67.78.86.90.93.96/55.62.68.79.87.91.94.96/56
1024 z3-expanded-derangement-torsion-1 62 //////0.1/0.2/1.2/0.3/1.3/2.3/0.4/1.4/2.4/3.4/0.5/1.5/2.5
    /3.5/4.5/6.7.8/6.9.10/7.12.14/10.13.15/11.14.15/8.17.18/9.16.19/11.18.19/12.16.20/13.17.20/////
    //31.32/31.33/32.33/31.34/32.34/33.34/31.35/32.35/33.35/34.35/31.36/32.36/33.36/34.36/35.36/37.
    38.39/37.40.41/38.43.45/41.44.46/42.45.46/39.48.49/40.47.50/42.49.50/43.47.51/44.48.51
1152 doubled-rigid-projective-plane 98 //0.1//0.3/1.3/2.4.5///7.8//7.10/8.10/9.11.12//0.14//14.16/1
    .16/2.15.17.18///20.21///23.24//23.26/20.26/21.24/22.25.27.28.29///31.32//31.34/20.32/21.34/22.
    33.35.36.37/23.31/7.32/8.24/9.25.33.39.40.41/14.26/3.34/4.15.27.35.39.43.44/10.16/11.17.28.36.4
    0.43.46/5.12.18.29.37.41.44.46///49.50//49.52/50.52/51.53.54///56.57//56.59/57.59/58.60.61//49.
    63//63.65/50.65/51.64.66.67///69.70///72.73//72.75/69.75/70.73/71.74.76.77.78///80.81//80.83/69
    .81/70.83/71.82.84.85.86/72.80/56.81/57.73/58.74.82.88.89.90/63.75/52.83/53.64.76.84.88.92.93/5
    9.65/60.66.77.85.89.92.95/54.61.67.78.86.90.93.95
4096 search-9.json#204 9 ////0.1/0.1/0.1/2.3/2.3
4224 doubled-decorated-suspension-plus-point 110 /0//2/3/0.2/0.2/5.6/0.2/5.8/6.8/3.7.9.10/0.2/0.2/1
    2.13/0.2/12.15/13.15/14.16.17/0.2/5.19/0.2/19.21/6.21/7.20.22.23/0.2/0.2/25.26/0.2/0.2/28.29/0.
    2/28.31/25.31/26.29/27.30.32.33.34/0.2/0.2/36.37/0.2/36.39/25.37/26.39/27.38.40.41.42/28.36/12.
    37/13.29/14.30.38.44.45.46/19.31/8.39/9.20.32.40.44.48.49/15.21/16.22.33.41.45.48.51/10.17.23.3
    4.42.46.49.51/1//55//57/58/55.57/55.57/60.61/55.57/60.63/61.63/58.62.64.65/55.57/55.57/67.68/55
    .57/67.70/68.70/69.71.72/55.57/60.74/55.57/74.76/61.76/62.75.77.78/55.57/55.57/80.81/55.57/55.5
    7/83.84/55.57/83.86/80.86/81.84/82.85.87.88.89/55.57/55.57/91.92/55.57/91.94/80.92/81.94/82.93.
    95.96.97/83.91/67.92/68.84/69.85.93.99.100.101/74.86/63.94/64.75.87.95.99.103.104/70.76/71.77.8
    8.96.100.103.106/65.72.78.89.97.101.104.106/56
5120 projected-z3-coverage-after-symmetry.json#15 14 ////1.2/0/1/3/0.3/0.3/1.2/2/1.2/1.2
5248 doubled-suspension 108 /0//2/3/0.2/0.2/5.6/0.2/5.8/6.8/3.7.9.10/0.2/0.2/12.13/0.2/12.15/13.15/
    14.16.17/0.2/5.19/0.2/19.21/6.21/7.20.22.23/0.2/0.2/25.26/0.2/0.2/28.29/0.2/28.31/25.31/26.29/2
    7.30.32.33.34/0.2/0.2/36.37/0.2/36.39/25.37/26.39/27.38.40.41.42/28.36/12.37/13.29/14.30.38.44.
    45.46/19.31/8.39/9.20.32.40.44.48.49/15.21/16.22.33.41.45.48.51/10.17.23.34.42.46.49.51//54//56
    /57/54.56/54.56/59.60/54.56/59.62/60.62/57.61.63.64/54.56/54.56/66.67/54.56/66.69/67.69/68.70.7
    1/54.56/59.73/54.56/73.75/60.75/61.74.76.77/54.56/54.56/79.80/54.56/54.56/82.83/54.56/82.85/79.
    85/80.83/81.84.86.87.88/54.56/54.56/90.91/54.56/90.93/79.91/80.93/81.92.94.95.96/82.90/66.91/67
    .83/68.84.92.98.99.100/73.85/62.93/63.74.86.94.98.102.103/69.75/70.76.87.95.99.102.105/64.71.77
    .88.96.100.103.105
8192 search-9.json#34 5 ///0.1.2/0.1.2
8320 search-9.json#137 8 ////0/1/0.1.2.3/0.1.2.3
9216 search-9.json#154 8 ////0.1.2/0.1.3/0.2.3/1.2.3
9344 search-before-fixed-point-sweep.json#246 14 ///////1.3.5.6/0.2.4.5/0.1.2.6//1.3.4.10/2.4.6.10/
    0.3.5.10
12288 search-9.json#43 5 //0.1/0.1/0.1
12416 search-9.json#83 6 //0.1/0.1/2.3/2.3
13312 search-9.json#119 7 //0/1/0.1/0.1/0.1
13440 search-before-fixed-point-sweep.json#249 10 ///0.1/0.2/0.1/1.2//1.7/0.7
1048576 z3-expanded-no-hspace-nonsemiregular-1 36 ///////1.2/1.3/2.3/1.4/2.4/3.4/1.5/2.5/3.5/4.5/1.
    6/2.6/3.6/4.6/5.6/7.8.9/7.10.11/8.13.15/11.14.16/12.15.16/9.18.19/10.17.20/12.19.20/13.17.21/0.
    14.18.21///32.33/32.33
1048704 search-before-fixed-point-sweep.json#243 10 /////3/0.1.5/0.1.5/2.4/2.4
1048768 projected-z3-coverage-after-fixed-point.json#1 12 //0///2.3.4/1/2.3/4.7//6.9/1.9
1049600 projected-z3-coverage-after-fixed-point.json#6 14 ///1.2/0.1////6.7/5.8/0.2/5.6/8/5.7
1049728 projected-z3-coverage-after-fixed-point.json#3 14 /0////2.3//4/0.4/3.6/9/2.9/0.4/2.6
1049792 distinct-rigid-projective-planes 104 //0.1//0.3/1.3/2.4.5///7.8//7.10/8.10/9.11.12//0.14//1
    4.16/1.16/2.15.17.18///20.21///23.24//23.26/20.26/21.24/22.25.27.28.29///31.32//31.34/20.32/21.
    34/22.33.35.36.37/23.31/7.32/8.24/9.25.33.39.40.41/14.26/3.34/4.15.27.35.39.43.44/10.16/11.17.2
    8.36.40.43.46/5.12.18.29.37.41.44.46///49.50//49.52/50.52/51.53.54///56.57//56.59/57.59/58.60.6
    1///63.64//63.66/64.66/65.67.68//56.70/49.70/50.57/51.58.71.72.73///75.76///78.79//78.81/75.81/
    76.79/77.80.82.83.84///86.87//86.89/75.87/76.89/77.88.90.91.92/78.86/63.87/64.79/65.80.88.94.95
    .96/70.81/59.89/60.71.82.90.94.98.99/52.66/53.67.72.83.91.95.98.101/54.61.68.73.84.92.96.99.101
1052672 z3-expanded-no-hspace-dimension-1 37 //0.1/0.1/0.1/0.1/0.1/0.1/2.3/2.4/3.4/2.5/3.5/4.5/2.6/
    3.6/4.6/5.6/2.7/3.7/4.7/5.7/6.7/8.9.10/8.11.12/9.14.16/12.15.17/13.16.17/10.19.20/11.18.21/13.2
    0.21/14.18.22/15.19.22///33.34/33.34
1052800 projected-z3-coverage-after-fixed-point.json#2 10 ////0.2/1.3/1.3/0.2/1.3/5
1052864 distinct-suspensions-plus-beat-point 115 ////1/2/3/0/7/4/0.1/0.1/0.1/0.1/0.1/0.1/0.1/0.1/0.
    1/0.1/0.1/0.1/0.1/0.1/0.1/0.1/6/2.3/2.3/2.3/2.3/2.3/2.3/2.3/2.3/2.3/2.3/2.3/2.3/2.3/2.3/2.3/2.3
    /2.3/2.3/10.11/10.12/11.12/13.14/13.15/14.15/10.16/16.17/11.17/18.19/20.21/20.22/18.22/19.21/23
    .24/23.25/18.24/19.25/20.23/13.24/14.21/16.22/12.25/15.17/27.28/27.29/28.29/30.31/30.32/31.32/3
    3.34/33.35/34.35/30.36/27.36/28.31/37.38/39.40/39.41/37.41/38.40/42.43/42.44/37.43/38.44/39.42/
    33.43/34.40/36.41/32.44/29.35/48.49.50/72.73.74/75.76.77/4.45.46.47/6.69.70.71/45.51.52.53/54.5
    5.56.57.58/54.59.60.61.62/69.72.78.79.80/81.82.83.84.85/81.86.87.88.89/48.55.59.63.64.65/75.82.
    86.90.91.92/46.51.56.60.63.66.67/49.52.57.61.64.66.68/73.78.83.87.90.93.94/47.50.53.58.62.65.67
    .68/70.76.79.84.88.91.93.95/71.74.77.80.85.89.92.94.95
1053696 projected-z3-coverage-after-fixed-point.json#5 14 ///1//0.1/0.4//0.4/2.7//2.10/1.4/7.10
1053824 projected-z3-coverage-after-symmetry.json#14 14 /////0/4/1/1.4/0.3/2.3/0.2/1.4/2.3
1053888 distinct-suspensions 114 /0//2/3/0.2/0.2/5.6/0.2/5.8/6.8/3.7.9.10/0.2/0.2/12.13/0.2/12.15/1
    3.15/14.16.17/0.2/5.19/0.2/19.21/6.21/7.20.22.23/0.2/0.2/25.26/0.2/0.2/28.29/0.2/28.31/25.31/26
    .29/27.30.32.33.34/0.2/0.2/36.37/0.2/36.39/25.37/26.39/27.38.40.41.42/28.36/12.37/13.29/14.30.3
    8.44.45.46/19.31/8.39/9.20.32.40.44.48.49/15.21/16.22.33.41.45.48.51/10.17.23.34.42.46.49.51//5
    4//56/57/54.56/54.56/59.60/54.56/59.62/60.62/57.61.63.64/54.56/54.56/66.67/54.56/66.69/67.69/68
    .70.71/54.56/54.56/73.74/54.56/73.76/74.76/75.77.78/54.56/66.80/59.80/60.67/61.68.81.82.83/54.5
    6/54.56/85.86/54.56/54.56/88.89/54.56/88.91/85.91/86.89/87.90.92.93.94/54.56/54.56/96.97/54.56/
    96.99/85.97/86.99/87.98.100.101.102/88.96/73.97/74.89/75.90.98.104.105.106/80.91/69.99/70.81.92
    .100.104.108.109/62.76/63.77.82.93.101.105.108.111/64.71.78.83.94.102.106.109.111
1056768 search-9.json#61 6 ////0.1.2/0.1.2.3
1056896 search-9.json#68 6 ///0/0.1.2/0.1.2
1056960 search-9.json#100 7 ////0.1/0.1.2/0.2.3
1057792 search-9.json#111 7 ///0.1/0.2/1.2/0.1.2
1057920 search-9.json#160 8 ///0/1/0.2/1.2/0.1.2
1057984 search-9.json#199 9 ////0/0.1/1.2/0.1.3/2.3
1060864 search-9.json#81 6 //0/0.1/0.1/0.1
1060992 search-9.json#82 6 //0/0.1/0.1/1.2
1061056 search-9.json#117 7 //0/0/0.1/1.2/1.2.3
1061888 search-9.json#163 8 ///0.1/0.1/0.1/0.2/1.2
1062016 search-9.json#107 7 ///0.1/0.1/0.2/1.2
1062080 search-9.json#161 8 ///0/0.1/1.2/1.3/2.3
1581056 z3-trial-nonsemiregular 32 ///////1.2/1.3/2.3/1.4/2.4/3.4/1.5/2.5/3.5/4.5/1.6/2.6/3.6/4.6/5
    .6/7.8.9/7.10.11/8.13.15/11.14.16/12.15.16/9.18.19/10.17.20/12.19.20/13.17.21/0.14.18.21
1581184 search-9.json#213 9 ///0.1/0.2/1.2/3.4/3.5/3.4.5
1581248 z3-expanded-rigid-torsion-1 33 ////////2.3/2.4/3.4/2.5/3.5/4.5/1.2.6/3.6/4.6/5.6/2.7/3.7/4.
    7/5.7/6.7/8.9.10/8.11.12/9.14.16/12.15.17/13.16.17/10.19.20/11.18.21/13.20.21/14.18.22/0.15.19.
    22
1582080 projective-plane-face-poset 31 //////0.1/0.2/1.2/0.3/1.3/2.3/0.4/1.4/2.4/3.4/0.5/1.5/2.5/3.
    5/4.5/6.7.8/6.9.10/7.12.14/10.13.15/11.14.15/8.17.18/9.16.19/11.18.19/12.16.20/13.17.20
1582208 projective-plane-faces-plus-beat-point 32 //////0/0.1/0.2/1.2/0.3/1.3/2.3/0.4/1.4/2.4/3.4/0
    .5/1.5/2.5/3.5/4.5/7.8.9/11.14.16/12.15.16/9.18.19/10.17.20/12.19.20/13.17.21/14.18.21/6.7.10.1
    1/6.8.13.15
1582272 projective-plane-faces-plus-two-beat-points 33 //////0/0/0.2/1.2/1.3/2.3/0.4/1.4/2.4/3.4/0.
    5/1.5/2.5/3.5/4.5/1.7/3.7/10.13.15/11.14.15/9.17.18/11.18.19/12.16.20/13.17.20/8.9.21/16.19.22/
    6.8.12.14/6.10.21.22
1585152 z3-trial-dimension-one 33 //0.1/0.1/0.1/0.1/0.1/0.1/2.3/2.4/3.4/2.5/3.5/4.5/2.6/3.6/4.6/5.6
    /2.7/3.7/4.7/5.7/6.7/8.9.10/8.11.12/9.14.16/12.15.17/13.16.17/10.19.20/11.18.21/13.20.21/14.18.
    22/15.19.22
1585280 dimension-one-search-plus-beat-point 34 //0/0.1/0.1/0.1/0.1/0.1/0.1/3.4/3.5/4.5/3.6/4.6/5.6
    /3.7/4.7/5.7/6.7/3.8/4.8/5.8/6.8/7.8/10.15.17/13.16.18/14.17.18/11.20.21/12.19.22/14.21.22/15.1
    9.23/16.20.23/2.9.10.11/2.9.12.13
1585344 dimension-one-search-plus-other-beat-point 34 //0/0.1/0.1/0.1/0.1/0.1/0.1/3.5/4.5/3.6/4.6/5
    .6/3.7/4.7/5.7/6.7/3.8/4.8/5.8/6.8/7.8/2.3.4/12.15.17/13.16.17/10.19.20/11.18.21/13.20.21/14.18
    .22/15.19.22/9.10.23/11.12.23/2.9.14.16
1586176 dimension-one-search-semiregular 35 //0.1/0.1/0.1/0.1/0.1/0.1/2.3/2.4/3.4/2.5/3.5/4.5/2.6/3
    .6/4.6/5.6/2.7/3.7/4.7/5.7/6.7/8.9.10/8.11.12/9.14.16/12.15.17/13.16.17/10.19.20/11.18.21/13.20
    .21/14.18.22/15.19.22/0/1
1586304 decorated-suspension-plus-beat-point 55 //0/1/0/3/0.1/0.1/0.1/0.1/0.1/0.1/0.1/0.1/0.1/0.1/0
    .1/0.1/0.1/0.1/0.1/0.1/6.7/6.8/7.8/9.10/9.11/10.11/6.12/12.13/7.13/14.15/16.17/16.18/14.18/15.1
    7/19.20/19.21/14.20/15.21/16.19/9.20/10.17/12.18/8.21/11.13/25.26.27/3.22.23.24/22.28.29.30/31.
    32.33.34.35/31.36.37.38.39/25.32.36.40.41.42/23.28.33.37.40.43.44/26.29.34.38.41.43.45/24.27.30
    .35.39.42.44.45
1586368 decorated-suspension 54 /0//2/3/0.2/0.2/5.6/0.2/5.8/6.8/3.7.9.10/0.2/0.2/12.13/0.2/12.15/13
    .15/14.16.17/0.2/5.19/0.2/19.21/6.21/7.20.22.23/0.2/0.2/25.26/0.2/0.2/28.29/0.2/28.31/25.31/26.
    29/27.30.32.33.34/0.2/0.2/36.37/0.2/36.39/25.37/26.39/27.38.40.41.42/28.36/12.37/13.29/14.30.38
    .44.45.46/19.31/8.39/9.20.32.40.44.48.49/15.21/16.22.33.41.45.48.51/10.17.23.34.42.46.49.51
2097152 search-9.json#91 7 /////0.1.2/0.1.2
2097280 search-9.json#126 8 //////0.1.2/0.1.3
2098176 search-before-fixed-point-sweep.json#251 10 ////1.2.3//1.3.5//1.2.5/2.3.5
2098304 projected-z3-coverage-after-fixed-point.json#8 12 ///1.2/0.1.2/0.2///0.1.7/0.7/1.7/
2099200 search-9.json#127 8 //////0.1.2/3.4.5
2099328 two-rigid-extremally-disconnected-copies 12 ///0/0.1/2.3.4////6/6.7/8.9.10
2101248 search-9.json#89 7 /////0.1/0.1
2101376 search-9.json#56 6 ////0.1/0.1
2101504 two-normal-nonextremally-disconnected-copies 10 /0/0/0/1.2//5/5/5/6.7
2101632 search-before-fixed-point-sweep.json#245 10 //0/1/3/0/1/2.5/5/3.6
2102016 search-9.json#176 8 //0/1/2/2/3/3
2102144 search-9.json#171 8 //0/0/1/1/2/4
2102272 search-9.json#132 8 /////0.1/0.2/1.2
2102400 search-9.json#134 8 ////0/1/0.1/0.1
2102528 two-normal-semiregular-copies 12 /0/0/1/2/1.2//6/6/7/8/7.8
2102656 doubled-rooted-tree 28 /0/1/0/1.3/0/3.5/0/7/0/7.9/0/11/5.9.11//14/15/14/15.17/14/17.19/14/2
    1/14/21.23/14/25/19.23.25
2103040 search-9.json#76 6 //0/0/1/1
2103296 search-9.json#58 6 ////0.1/2.3
2103424 search-9.json#138 8 ////0/1/2.4/3.5
2103552 search-9.json#172 8 //0/0/1/1/2.3/4.5
2103680 two-pentagons 10 /0/1/0/2.3//5/6/5/7.8
2104064 search-9.json#63 6 ///0/1/2
2104192 search-9.json#13 4 //0/1
2105089 search-9.json#4 3 //
2105249 search-9.json#2 2 /
3145728 search-9.json#88 7 /////0/0.1.2.3
3145856 search-9.json#52 6 ////0/0.1.2
3145920 search-9.json#93 7 ////0/1/1.2.4
3146752 search-9.json#135 8 ////0/1/2/0.1.2
3146880 search-9.json#183 9 /////0/1.2/1.3/0.2.3
3146944 rigid-semiregular-plus-point 10 ////0/1/0.2/0.1.3/2.3/
3147776 search-9.json#25 5 ////0.1.2
3147904 search-9.json#55 6 ////0/1.2.4
3147968 search-9.json#95 7 ////0/0.1/2.4.5
3149824 search-9.json#87 7 /////0/0.1
3149952 search-9.json#31 5 ///0.1/0.1
3150016 search-9.json#27 5 ///0/0.1
3150080 search-9.json#113 7 //0/0/0/0/2.3.4
3150208 search-9.json#73 6 //0/0/0/2.3
3150272 search-9.json#78 6 //0/0/2/2.3
3150592 search-9.json#71 6 //0/0/0/1
3150720 search-9.json#37 5 //0/0/1
3150784 search-9.json#38 5 //0/0/2
3150848 search-9.json#98 7 ////0.1/0.2/1.2
3150976 search-9.json#62 6 ///0/1/0.1
3151040 search-9.json#156 8 ///0/0/1/3/1.3
3151104 search-9.json#170 8 //0/0/0/2.3/2.4/3.4
3151232 search-9.json#118 7 //0/0/2/3/2.3
3151296 search-9.json#215 9 //0/0/2/2/3/4/3.4
3151616 search-9.json#101 7 ///0/0/1/1
3151632 search-9.json#36 5 //0/0/0
3151744 search-9.json#77 6 //0/0/2/2
3151760 search-9.json#12 4 //0/0
3151872 search-9.json#50 6 /////0.1
3152000 search-9.json#10 4 ///0.1
3152064 search-9.json#29 5 ///0/1.3
3152128 search-9.json#74 6 //0/0/0/2.3.4
3152256 search-9.json#39 5 //0/0/2.3
3152320 search-9.json#79 6 //0/0/2/3.4
3152640 search-9.json#54 6 ////0/4
3152656 search-9.json#24 5 ////0
3152768 search-9.json#26 5 ///0/1
3152784 search-9.json#9 4 ///0
3152832 search-9.json#15 4 //0/2
3152848 search-9.json#5 3 //0
3678208 search-9.json#53 6 ////0/0.1.2.3
3678336 search-9.json#28 5 ///0/0.1.2
3678400 search-9.json#64 6 ///0/1/1.2.3
3679232 search-9.json#103 7 ///0/1/2/0.1.2
3679360 search-9.json#155 8 ///0/0/1/2/0.1.2
3679424 reverse-face-poset-of-cone-on-asymmetric-tree 27 //////0/1/2/3/4/5/0.1.3/0/1.2/2/3.4/4.5/5/
    6.7.9.12/6.13/7.8.14/8.15/9.10.16/10.11.17/11.18/12.13.14.15.16.17.18
3682304 search-9.json#72 6 //0/0/0/0.1
3682432 search-9.json#32 5 ///0.1/0.2
3682496 search-9.json#14 4 //0/0.1
3683328 search-9.json#114 7 //0/0/0/1/0.1
3683456 search-9.json#40 5 //0/1/0.1
3683520 search-9.json#116 7 //0/0/1/2/1.2
3713024 search-9.json#35 5 ///0.1.2/3
3713152 search-9.json#30 5 ///0/1.2.3
3713216 search-9.json#67 6 ///0/0.1/2.3.4
3717120 search-9.json#75 6 //0/0/0/1.2.3.4
3717248 search-9.json#18 4 //0.1/2
3717312 search-9.json#16 4 //0/1.2
3748096 search-9.json#84 6 /0/0/0/0/1.2.3
3748224 search-9.json#44 5 /0/0/0/1.2
3748288 search-9.json#47 5 /0/0/1/1.2
3748608 search-9.json#49 5 /0/1/1/1
3748736 search-9.json#22 4 /0/1/1
3748800 search-9.json#20 4 /0/0/1
3749120 search-9.json#124 7 /0/0/0/1.2/1.3/2.3
3749248 search-9.json#86 6 /0/0/1/2/1.2
3749312 search-9.json#181 8 /0/0/1/1/2/3/2.3
3749632 search-9.json#85 6 /0/0/1/1/1
3749760 search-9.json#46 5 /0/0/1/1
3782912 search-9.json#45 5 /0/0/0/1.2.3
3783040 search-9.json#21 4 /0/0/1.2
3783104 search-9.json#48 5 /0/0/1/2.3
3800000 search-9.json#23 4 /0/1/2
3931072 search-9.json#8 3 /0/1
4106240 search-9.json#11 4 ///0.1.2
4110464 search-9.json#6 3 //0.1
4142864 search-9.json#19 4 /0/0/0
4142992 search-9.json#7 3 /0/0
4193232 search-9.json#3 2 /0
4194283 search-9.json#1 1
4194304 search-before-fixed-point-sweep.json#256 10 /////1.3//1.2.3/0.4.6/0.4
4194432 search-before-fixed-point-sweep.json#254 10 //////1.2.4/0.5/0.5/1.3.4
4195328 tripled-suspension-and-tripled-bicycle 213 /0//2/3/0.2/0.2/5.6/0.2/5.8/6.8/3.7.9.10/0.2/0.2
    /12.13/0.2/12.15/13.15/14.16.17/0.2/5.19/0.2/19.21/6.21/7.20.22.23/0.2/0.2/25.26/0.2/0.2/28.29/
    0.2/28.31/25.31/26.29/27.30.32.33.34/0.2/0.2/36.37/0.2/36.39/25.37/26.39/27.38.40.41.42/28.36/1
    2.37/13.29/14.30.38.44.45.46/19.31/8.39/9.20.32.40.44.48.49/15.21/16.22.33.41.45.48.51/10.17.23
    .34.42.46.49.51//54//56/57/54.56/54.56/59.60/54.56/59.62/60.62/57.61.63.64/54.56/54.56/66.67/54
    .56/66.69/67.69/68.70.71/54.56/59.73/54.56/73.75/60.75/61.74.76.77/54.56/54.56/79.80/54.56/54.5
    6/82.83/54.56/82.85/79.85/80.83/81.84.86.87.88/54.56/54.56/90.91/54.56/90.93/79.91/80.93/81.92.
    94.95.96/82.90/66.91/67.83/68.84.92.98.99.100/73.85/62.93/63.74.86.94.98.102.103/69.75/70.76.87
    .95.99.102.105/64.71.77.88.96.100.103.105//108//110/111/108.110/108.110/113.114/108.110/113.116
    /114.116/111.115.117.118/108.110/108.110/120.121/108.110/120.123/121.123/122.124.125/108.110/11
    3.127/108.110/127.129/114.129/115.128.130.131/108.110/108.110/133.134/108.110/108.110/136.137/1
    08.110/136.139/133.139/134.137/135.138.140.141.142/108.110/108.110/144.145/108.110/144.147/133.
    145/134.147/135.146.148.149.150/136.144/120.145/121.137/122.138.146.152.153.154/127.139/116.147
    /117.128.140.148.152.156.157/123.129/124.130.141.149.153.156.159/118.125.131.142.150.154.157.15
    9//162//164///166.167//166.169//162.169.171///173.174//164.173.176/167.171.174.176//179//181///
    183.184//183.186//179.186.188///190.191//181.190.193/184.188.191.193//196//198///200.201//200.2
    03//196.203.205///207.208//198.207.210/201.205.208.210
4195456 two-rigid-semiregular-copies 18 ////0/1/0.2/0.1.3/2.3/////9/10/9.11/9.10.12/11.12
4198400 search-9.json#144 8 ////0.1/0.1/2.3/2.3
4198528 search-before-fixed-point-sweep.json#247 10 ///0.1//2.4/0.1/5/2.4/8
4199424 search-before-fixed-point-sweep.json#241 12 /////2.4/2/2.4/4/0.3/0.1/1.3
4199552 projected-z3-coverage-after-fixed-point.json#12 16 //1///2.4/1.3/3.4//2/8//10/0.8/0.11/10.1
    1
4202496 search-9.json#129 8 //////0.1.2.3/0.1.4.5
4202624 search-9.json#60 6 ////0.1.2/0.1.3
4203520 search-before-fixed-point-sweep.json#255 12 ///0.2/3/0.1/1.2/3.5/3.6/5/6/5.6
4203648 search-before-fixed-point-sweep.json#250 10 //0//3//0.3.5/0.1.3/1/5
4206592 search-9.json#173 8 //0/0/1/1/1.2.3/0.4.5
4206720 search-9.json#17 4 //0.1/0.1
4207616 search-9.json#70 6 ///0.1/0.2/1.2
4207744 search-9.json#80 6 //0/1/0.1/0.1
4456423 search-9.json#0 0
5242880 z3-expanded-euler-torsion-1 36 //////0.1/0.2/1.2/0.3/1.3/2.3/0.4/1.4/2.4/3.4/0.5/1.5/2.5/3.
    5/4.5/6.7.8/6.9.10/7.12.14/10.13.15/11.14.15/8.17.18/9.16.19/11.18.19/12.16.20/13.17.20///31.32
    /31.32/31.32
5243008 search-9.json#185 9 /////0.1/0.1/2.3/2.3.4
5243072 projected-z3-coverage-after-fixed-point.json#9 12 ///0/1.2/1.2/5/2//3.8//3.8.10
5243904 projected-z3-coverage-after-fixed-point.json#7 14 //0//1.3///1.6///5.9/0.3.6/8.9/5.8
5244032 symmetric-suspension-and-bicycle 70 /0//2/0.2/0.2/4.5/0.2/4.7/5.7/6.8.9/0.2/0.2/11.12/0.2/1
    1.14/12.14/13.15.16/0.2/4.18/0.2/18.20/5.20/6.19.21.22/0.2/0.2/24.25/0.2/0.2/27.28/0.2/27.30/24
    .30/25.28/26.29.31.32.33/0.2/0.2/35.36/0.2/35.38/24.36/25.38/26.37.39.40.41/27.35/11.36/12.28/1
    3.29.37.43.44.45/18.30/7.38/8.19.31.39.43.47.48/14.20/15.21.32.40.44.47.50/9.16.22.33.41.45.48.
    50//53//55///57.58//57.60//53.60.62///64.65//55.64.67/58.62.65.67
5244096 projected-z3-coverage-after-fixed-point.json#0 16 /0///0.3///2.5/3/1/6//11/5.6.11/1.3/2.11
5246976 z3-expanded-no-hspace-dimension-2 38 //0.1/0.1/0.1/0.1/0.1/0.1/2.3/2.4/3.4/2.5/3.5/4.5/2.6/
    3.6/4.6/5.6/2.7/3.7/4.7/5.7/6.7/8.9.10/8.11.12/9.14.16/12.15.17/13.16.17/10.19.20/11.18.21/13.2
    0.21/14.18.22/15.19.22///33.34/33.34/33.34
5247104 search-9.json#197 9 ////0/0.1/0.1/2.3/2.3
5247168 search-before-fixed-point-sweep.json#240 12 /0//1.2//3/4//6.7/1.2/0/4.7
5248000 projected-z3-coverage-after-fixed-point.json#11 14 ///0///2.5//4.7/4/1.2/1.5/0.7/4.7
5248128 search-before-fixed-point-sweep.json#242 14 ////3/2/1.5/0.2/0.1//3.9/3.9/5/9
5248192 sweep-242-plus-beat-point 15 /////2/4/3/7/0.2/0.1/3.4/5/1.5/4.7
5251072 search-9.json#90 7 /////0.1/0.1.2.3.4
5251200 search-9.json#33 5 ///0.1/0.1.2
5251264 search-9.json#65 6 ///0/0.1/0.1.2
5252096 search-before-fixed-point-sweep.json#253 10 ////0.1/3/0.2/3/3/1.2.3
5252224 search-9.json#141 8 ////0/1.2/1.3/0.2.3
5252288 search-9.json#196 9 ////0/1/0.2/0.1.3/2.3
5255168 search-9.json#115 7 //0/0/0/0.1/0.1
5255296 search-9.json#41 5 //0/0.1/0.1
5255360 search-9.json#42 5 //0/0.1/1.2
5256192 search-9.json#169 8 //0/0/0/1/0.1/0.1
5256320 search-9.json#105 7 ///0/0.1/0.2/1.2
5256384 search-9.json#120 7 //0/1/0.1/2/1.2
5775360 circle-model-plus-three-twins 17 ////0/0/0/0.1/1.2/2.3/0.3/0.2/1.3/7.8.9/7.9.10/7.9.11.12/8
    .10.11.12
5775488 circle-model-figure-2 14 ////0.1/1.2/2.3/0.3/4.5.6/4.6.7/0.2/1.3/4.6.10.11/5.7.10.11
5775552 circle-model-plus-beat-point 15 ////0/0.1/1.2/2.3/0.3/0.2/1.3/5.6.7/5.7.8/5.7.9.10/6.8.9.10
5776384 circle-model-plus-three-twins-semiregular 23 ////0/0/0/0.1/1.2/2.3/0.3/0.2/1.3/7.8.9/7.9.10
    /7.9.11.12/8.10.11.12/7/8/9/10/11/12
5776512 circle-model-semiregular 20 ////0.1/1.2/2.3/0.3/4.5.6/4.6.7/0.2/1.3/4.6.10.11/5.7.10.11/4/5
    /6/7/10/11
5776576 circle-model-plus-beat-point-semiregular 21 ////0/0.1/1.2/2.3/0.3/0.2/1.3/5.6.7/5.7.8/5.7.9
    .10/6.8.9.10/5/6/7/8/9/10
5779456 double-suspension-of-circle-model-with-twins 21 //0.1/0.1/2.3/2.3/2.3/2.3/4/4/4/4.5/5.6/6.7
    /4.7/4.6/5.7/11.12.13/11.13.14/11.13.15.16/12.14.15.16
5779584 double-suspension-of-circle-model 18 //0.1/0.1/2.3/2.3/2.3/2.3/4.5/5.6/6.7/4.7/8.9.10/8.10.
    11/4.6/5.7/8.10.14.15/9.11.14.15
5779648 rigid-double-suspension-of-circle-model 20 //0/0.1/1.2/3.4/3.4/3.4/3.4/5/5.6/6.7/7.8/5.8/5.
    7/6.8/10.11.12/10.12.13/10.12.14.15/11.13.14.15
5780480 double-suspension-of-circle-model-with-twins-semiregular 35 //0.1/0.1/2.3/2.3/2.3/2.3/4/4/4
    /4.5/5.6/6.7/4.7/4.6/5.7/11.12.13/11.13.14/11.13.15.16/12.14.15.16/0/1/2/3/4/5/6/7/11/12/13/14/
    15/16
5780608 double-suspension-of-circle-model-semiregular 32 //0.1/0.1/2.3/2.3/2.3/2.3/4.5/5.6/6.7/4.7/
    8.9.10/8.10.11/4.6/5.7/8.10.14.15/9.11.14.15/0/1/2/3/4/5/6/7/8/9/10/11/14/15
5780672 rigid-double-suspension-of-circle-model-semiregular 30 //0/0.1/1.2/3.4/3.4/3.4/3.4/5/5.6/6.
    7/7.8/5.8/5.7/6.8/10.11.12/10.12.13/10.12.14.15/11.13.14.15/1/2/3/4/10/11/12/13/14/15
6291456 search-9.json#128 8 //////0.1.2.3/0.1.2.3
6291584 search-before-fixed-point-sweep.json#252 10 ///0.1.2////1.6/1.2.6/0.2
6292480 search-before-fixed-point-sweep.json#257 12 ///////0.1.5//0.3.5/1.3.5/0.1.3
6292608 doubled-rooted-tree-and-doubled-bicycle 62 /0/1/0/1.3/0/3.5/0/7/0/7.9/0/11/5.9.11//14/15/14
    /15.17/14/17.19/14/21/14/21.23/14/25/19.23.25//28//30///32.33//32.35//28.35.37///39.40//30.39.4
    2/33.37.40.42//45//47///49.50//49.52//45.52.54///56.57//47.56.59/50.54.57.59
6295552 search-9.json#142 8 ////0.1/0.1/0.1/0.1
6295680 projected-z3-coverage-after-fixed-point.json#10 10 ///0.1/1/0//0.1/1.5/0.4
6296576 search-before-fixed-point-sweep.json#244 10 ///1/0.1/0/0.1/0.1/0.1/
6296704 projected-z3-coverage-after-fixed-point.json#4 12 ///0.1/0.2/0.2///0.7//1.2/2.7
7340032 search-9.json#59 6 ////0.1.2/0.1.2
7340160 search-9.json#96 7 ////0/0.1.2/0.1.2
7340224 search-9.json#133 8 /////0.1/0.1.2/0.2.3
7341056 search-9.json#190 9 /////0.1/0.2/1.2/0.1.2
7341184 search-9.json#195 9 ////0/1/0.2/1.2/0.1.2
7341248 search-before-fixed-point-sweep.json#248 10 ///0.1/2//0.2/1.6/4.6/1.4
7344128 search-9.json#69 6 ///0.1/0.1/0.1
7344256 search-9.json#104 7 ///0/0.1/0.1/1.3
7344320 search-9.json#157 8 ///0/0/0.1/1.3/1.3.4
7345152 search-9.json#158 8 ///0/1/0.1/0.1/0.1
7345280 search-9.json#143 8 ////0.1/0.1/0.2/1.2
7345344 search-9.json#200 9 ////0/0.1/1.2/1.4/2.4
"""


@dataclass
class Witness:
    word: int
    label: str
    downs: Order

    @property
    def n(self) -> int:
        return len(self.downs)

    def value(self, prop: str) -> bool:
        return bool(self.word >> BIT[prop] & 1)


def parse_witnesses(text: str = WITNESS_DATA) -> list[Witness]:
    records: list[str] = []
    for line in text.splitlines():
        if not line.strip():
            continue
        if line[0].isspace():
            records[-1] += line.strip()
        else:
            records.append(line.strip())
    out = []
    for record in records:
        parts = record.split(" ")
        word, label, n = int(parts[0]), parts[1], int(parts[2])
        body = parts[3] if len(parts) > 3 else ""
        groups = body.split("/") if n else []
        assert len(groups) == n, label
        pairs = [(int(i), j) for j, g in enumerate(groups) if g for i in g.split(".")]
        downs = cert.from_covers(n, pairs)
        assert all(downs[j] < 1 << (j + 1) for j in range(n)), label
        out.append(Witness(word, label, downs))
    return out


# ---------------------------------------------------------------- posets

def bits(mask: int) -> list[int]:
    out = []
    while mask:
        low = mask & -mask
        out.append(low.bit_length() - 1)
        mask ^= low
    return out


def ups_of(downs: Order) -> Order:
    rows = [0] * len(downs)
    for j, lower in enumerate(downs):
        for i in bits(lower):
            rows[i] |= 1 << j
    return tuple(rows)


def dismantle(downs: Order) -> tuple[list[tuple[int, int]], int]:
    """Remove beat points in label order until none is left; the steps `(x, y)` name the
    greatest point below (`y < x`) or the least point above (`y > x`) the removed point."""
    try:
        from topology_by_example._query import poset_dismantle as _native_dismantle
    except ImportError:
        _native_dismantle = None
    if _native_dismantle is not None and len(downs) > 0:
        return _native_dismantle(len(downs), downs)
    ups = ups_of(downs)
    s = (1 << len(downs)) - 1
    steps = []
    while True:
        left = s
        while left:
            bit = left & -left
            left ^= bit
            x = bit.bit_length() - 1
            others = s ^ bit
            # the first point of each side that is related to all of that side, the lower first
            for rows, side in ((downs, downs[x] & others), (ups, ups[x] & others)):
                rest = side
                while rest:
                    low = rest & -rest
                    rest ^= low
                    y = low.bit_length() - 1
                    if side & rows[y] == side:
                        break
                else:
                    continue
                break
            else:
                continue
            steps.append((x, y))
            s = others
            break
        else:
            return steps, s


def retraction(n: int, steps: list[tuple[int, int]]) -> list[int]:
    r = list(range(n))
    for x, y in reversed(steps):
        r[x] = r[y]
    return r


def restrict(downs: Order, kept: list[int]) -> Order:
    return tuple(sum(1 << a for a, x in enumerate(kept) if downs[y] >> x & 1) for y in kept)


def isolated_points(downs: Order, t: int) -> list[int]:
    ups = ups_of(downs)
    return [q for q in bits(t) if downs[q] & t == 1 << q and ups[q] & t == 1 << q]


def isomorphism(a: Order, b: Order) -> list[int] | None:
    """An order isomorphism from `a` to `b` as a list of images, if there is one."""
    n = len(a)
    if n != len(b):
        return None
    if a == b:
        return list(range(n))
    ua, ub = ups_of(a), ups_of(b)
    sig_a = [(a[x].bit_count(), ua[x].bit_count()) for x in range(n)]
    sig_b = [(b[x].bit_count(), ub[x].bit_count()) for x in range(n)]
    if sorted(sig_a) != sorted(sig_b):
        return None
    # Refine the degree classes jointly. Any isomorphism must preserve
    # the multisets of colours above and below each point. This prunes
    # large symmetric examples without changing the first valid labelling.
    if n >= 20:
        def signatures(down, up, colours):
            return [(colours[x], tuple(sorted(colours[i] for i in bits(down[x]))),
                     tuple(sorted(colours[i] for i in bits(up[x])))) for x in range(n)]

        while True:
            palette = {s: i for i, s in enumerate(sorted(set(sig_a)))}
            sa = signatures(a, ua, [palette[s] for s in sig_a])
            sb = signatures(b, ub, [palette[s] for s in sig_b])
            if sorted(sa) != sorted(sb):
                return None
            sig_a, sig_b = sa, sb
            if len(set(sa)) == len(palette):
                break
    if n >= 60:
        # A fixed assignment order can spend most of the search permuting
        # incomparable minima before examining any of their upper bounds.
        # Choose a smallest domain and propagate both order directions.
        full = (1 << n) - 1
        initial = [sum(1 << j for j, t in enumerate(sig_b) if t == s) for s in sig_a]
        result = [-1] * n

        def match(todo: int, domains: list[int]) -> bool:
            if not todo:
                return True
            x = min(bits(todo), key=lambda i: domains[i].bit_count())
            rest = todo ^ (1 << x)
            for v in bits(domains[x]):
                new = domains.copy()
                for i in bits(rest):
                    allowed = (b[v] if a[x] >> i & 1 else full ^ b[v])
                    allowed &= (ub[v] if ua[x] >> i & 1 else full ^ ub[v])
                    new[i] &= allowed & ~(1 << v)
                    if not new[i]:
                        break
                else:
                    result[x] = v
                    if match(rest, new):
                        return True
            return False

        return result if match(full, initial) else None
    image: list[int] = []
    used = 0

    def go(x: int) -> bool:
        nonlocal used
        if x == n:
            return True
        for v in range(n):
            if used >> v & 1 or sig_b[v] != sig_a[x]:
                continue
            if all((a[x] >> i & 1) == (b[v] >> image[i] & 1)
                   and (a[i] >> x & 1) == (b[image[i]] >> v & 1) for i in range(x)):
                image.append(v)
                used |= 1 << v
                if go(x + 1):
                    return True
                image.pop()
                used ^= 1 << v
        return False

    return image if go(0) else None


def euler(downs: Order) -> int:
    """The Euler characteristic of the order complex (alternating count of chains)."""
    try:
        from topology_by_example._query import poset_euler as _native_euler
    except ImportError:
        _native_euler = None
    if _native_euler is not None and downs:
        return _native_euler(len(downs), downs)
    n = len(downs)
    # chains[k][x]: number of chains with k + 1 points whose top is x
    total = 0
    counts = [1] * n
    sign = 1
    below = [bits(downs[x] & ~(1 << x)) for x in range(n)]
    while any(counts):
        total += sign * sum(counts)
        counts = [sum(counts[y] for y in ys) for ys in below]
        sign = -sign
    return total


# ---------------------------------------------------------------- automorphisms

def find_aut(p: cert.Poset, domains: list[int], max_nodes: int = 200000) -> Order | None:
    try:
        cert.search(p, domains, strict=True, accept=False, max_nodes=max_nodes)
    except cert.Counterexample as found:
        return tuple(found.image)
    return None


def moving_aut(p: cert.Poset) -> Order | None:
    start = cert.degree_domains(p)
    for x in range(p.n):
        d = list(start)
        d[x] &= ~(1 << x)
        if d[x]:
            g = find_aut(p, d)
            if g is not None:
                return g
    return None


def noncommuting_pair(p: cert.Poset, auts: list[Order]) -> tuple[Order, Order] | None:
    for g in auts:
        for k in auts:
            if any(g[k[i]] != k[g[i]] for i in range(p.n)):
                return g, k
    return None


def forced_squares(p: cert.Poset, *, allow_empty: bool = False) -> bool:
    """Mirror Problem.forcedSquares or Problem.reverseDomains. Failure is inconclusive."""
    stats = cert.Stats()
    domains = cert.propagate(p, cert.degree_domains(p), True, stats)
    for x, mask in enumerate(domains):
        for y in bits(mask & ~(1 << x)):
            pinned = domains.copy()
            pinned[x] = 1 << y
            reverse = cert.propagate(p, pinned, True, stats)[y]
            if reverse != 1 << x and not (allow_empty and reverse == 0):
                return False
    return True


def forced_products(p: cert.Poset) -> bool:
    """Mirror Problem.forcedProducts, caching each propagated assignment."""
    stats = cert.Stats()
    domains = cert.propagate(p, cert.degree_domains(p), True, stats)
    for x, mask in enumerate(domains):
        images = {}
        for y in bits(mask):
            pinned = domains.copy()
            pinned[x] = 1 << y
            images[y] = cert.propagate(p, pinned, True, stats)
        if any((images[y][z] | images[z][y]).bit_count() != 1 for y in images for z in images):
            return False
    return True


def noncommuting_generators(p: cert.Poset) -> tuple[Order, Order] | None:
    """Try coset representatives down the chain fixing successive points.

    For each possible image of x under the subgroup fixing all earlier points,
    choose one representative. Together with the next stabilizer these generate
    that subgroup. Testing pairs as we go avoids enumerating the entire group,
    and works even when the first moving automorphism is central.
    """
    domains = cert.degree_domains(p)
    generators = []
    for x in range(p.n):
        for v in bits(domains[x] & ~(1 << x)):
            d = domains.copy()
            d[x] = 1 << v
            g = find_aut(p, d)
            if g is None:
                continue
            for k in generators:
                if any(g[k[i]] != k[g[i]] for i in range(p.n)):
                    return g, k
            generators.append(g)
        domains[x] = 1 << x
    return None


def targeted_noncommuting(p: cert.Poset, g: Order) -> Order | None:
    """An automorphism `k` with `k(g(x)) != g(k(x))` for some `x`."""
    start = cert.degree_domains(p)
    for x in range(p.n):
        for v in bits(start[x]):
            d = list(start)
            d[x] = 1 << v
            d[g[x]] &= ~(1 << g[v])
            if d[g[x]]:
                k = find_aut(p, d)
                if k is not None:
                    return k
    return None


# ---------------------------------------------------------------- Lean text
