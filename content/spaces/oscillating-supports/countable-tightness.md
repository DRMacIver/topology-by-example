---
value: true
status: lean
lean: TopologyByExample.OscillatingSupports.countablyTight
---
Suppose $x\in\overline A$. Choose a label representing $x$ and start
with its rank $\theta_0$. At stage $n$ consider the
[network tests](../../theorems/oscillating-supports-network-weight.md)
using only ranks at most $\theta_n$. There are countably many finite
conjunctions. For each that meets $A$, choose one point of $A$ in it.
Take $\theta_{n+1}>\theta_n$ above the ranks of representatives of all
points just chosen.

Let $\delta=\sup_n\theta_n$. All the chosen points and $x$ vanish at
ranks at least $\delta$. In a basic neighbourhood of $x$ the finitely
many conditions below $\delta$ use ranks below some $\theta_n$.
A point of $A$ meeting those conditions satisfies a finite conjunction
at that stage which implies them, by local constancy at each of these
ranks. Thus a chosen point lies in the given neighbourhood. $\blacksquare$
