---
property: totally-disconnected
value: true
status: lean
lean: instance
---
Let $C$ be connected. If it contains two distinct nodes, take the
least $i$ where the entries on $C$ vary, counting an absent bit as a
blank. If some $z\in C$ is blank at $i$, its domain lies below $i$.
Hence every node of $C$ extends $z$, so $E(z)\cap C=\{z\}$.
This singleton is also [closed](t1.md), contradicting connectedness.

Otherwise the two values at $i$ partition $C$ into disjoint nonempty
relatively open sets, since testing $i$ fixes its value. This too is
impossible. $\blacksquare$
