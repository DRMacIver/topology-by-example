---
value: true
status: lean
lean: TopologyByExample.TailFan.omegaRothberger
lean_proof: TopologyByExample.TailFan.omegaRothberger (TopologyByExample.TailFan.exists_dominating required_pos_ch).choose_spec
---
## Proof

Let $(\mathcal U_n)$ be a sequence of $\omega$-covers and let $A$ be a
countable set of points. Enumerate $A$ together with the tip and all
nodes. Choose $V_n\in\mathcal U_n$ containing the first $n$ points of
this enumeration and all nodes with labels of length $n$ in rows $k\le n$.
Every point of the enumeration belongs to $V_n$ for all sufficiently large $n$.

Let $g(n)$ be the largest threshold needed for $V_n$ at these finitely
many nodes. For all but countably many branches $b$ we have
$g(n)\le w_b(n)$ for all sufficiently large $n$. For such $b$ and any $k$,
the node in row $k$ labelled by the first $n$ digits of $b$ shows that
$(k,b)\in V_n$ for all sufficiently large $n$.

Only the leaves in countably many columns are exceptional, and these form a
countable set. The space is therefore ω-Rothberger by
[selection with countably many exceptions](../../theorems/omega-rothberger-countable-exceptions.md).
$\blacksquare$
