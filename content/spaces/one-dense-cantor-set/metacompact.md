---
value: true
status: lean
lean: instance
---
Call a set an $F_\sigma$ if it is a union of countably many closed sets. We first show that every open set $W$ is
an $F_\sigma$. Every open set of the metrizable space $C$ is an $F_\sigma$ in $C$, hence also in the finer topology. For $n\in\mathbb N$ the set of $x\in C$ with $x_k=1$ for
all $k\geq n$ is closed in $C$, and $D$ is the union of these sets, so $D$ is an $F_\sigma$. Every open set has the form
$W=U\cup(V\cap D)$ with $U,V$ open in $C$, so it is an $F_\sigma$.

Hence every closed set is a $G_\delta$, and
[spaces whose closed sets are $G_\delta$ are countably metacompact](../../theorems/closed-gdelta-implies-countably-metacompact.md).
The space is [second countable](second-countable.md), so it is [Lindelöf](../../theorems/second-countable-implies-lindelof.md). Finally,
[Lindelöf countably metacompact spaces are metacompact](../../theorems/lindelof-countably-metacompact-implies-metacompact.md). $\blacksquare$
