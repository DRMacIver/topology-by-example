---
name: Open sets of a layered and countably modified space have closures of open sets of the original space
kind: general
concerns: {properties: [extremally-disconnected, countable-pi-weight, countable-tightness]}
status: lean
lean: TopologyByExample.SpreadClosure.open_closures
---
## Statement

Let $X$ be regular Hausdorff without isolated points, of
[countable $\pi$-weight](../properties/countable-pi-weight.md).
Suppose $\ell:X\to P$ is a labelling by a join semilattice such that
each infinite subset accumulates in every layer $\ell^{-1}(p)$. Form the
[countable modification](countable-modification-local-pi-bases.md) $Y$
of the [layered topology](../glossary/layered-topology.md). For
$V\subseteq X$ and $p\in P$ put $V_{\ge p}=\{x\in V:\ell(x)\ge p\}$.
For open $U$ in $Y$, let
$$R(U)=\bigcup\{V:V\text{ open in }X,\ V_{\ge p}\subseteq U
                    \text{ for some }p\in P\}.$$
The closure of $U$ in $Y$ equals the closure of $R(U)$ in $X$ on
the same set of points. In particular $Y$ is
[extremally disconnected](../properties/extremally-disconnected.md)
if $X$ is.

## Proof

Fix a countable $\pi$-base $\mathcal B$ of $X$. Every open
neighbourhood in $X$ of a point of $U$ meets $U$ in a set open
in $Y$. This intersection contains a nonempty
[slice](modified-layers-local-pi-bases.md) $B_{\ge p}$, so the
neighbourhood meets $R(U)$. Since the topology of $Y$ is finer
than that of $X$, this proves one inclusion.

Conversely take $x$ in the closure of $R(U)$ in $X$. For each
$B\in\mathcal B$ for which $B_{\ge p}\subseteq U$ for some $p$,
choose such a $p$ and a point of $B$ with label $p\vee\ell(x)$.
The resulting countable set is contained in $U$. For every open
neighbourhood $W$ of $x$ in $X$ there is a $V$ from the defining
union meeting $W$. Take $B\in\mathcal B$ contained in $V\cap W$.
Its chosen point belongs to $W_{\ge\ell(x)}$. Thus $x$ is in the
closure of the chosen set in the layered topology. Countable
modification leaves that closure unchanged.

Finally $R(U)$ is open in $X$. If $X$ is extremally disconnected
its closure is open in $X$, hence also in $Y$. $\blacksquare$
