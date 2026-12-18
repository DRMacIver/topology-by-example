---
name: Distinct Luzin labels for all ranks and heights
order: 1
status: lean
lean: TopologyByExample.LuzinLevels.exists_labels
---
## Statement

Under [diamond](../../../axioms/diamond.md) the
[space of Luzin levels](../index.md) admits an injective labelling
$p:X\to\mathbb R$ whose range at each fixed rank and height is dense,
such that $p^{-1}(F)$ is countable for every closed nowhere dense
set $F\subseteq\mathbb R$.

## Proof

Fix a countable basis $(B_k)$ of nonempty open subsets of $\mathbb R$.
Since [diamond implies CH](../../../theorems/diamond-implies-ch.md),
and open sets are unions of basic sets, we can list all closed
nowhere dense subsets as $(F_\beta)_{\beta<\omega_1}$.

For $x=(\alpha,n,k)$ allow as labels the set
$$
B_k\setminus\bigcup_{\beta\le\alpha}F_\beta.
$$
This is uncountable by the Baire category theorem. Since
$|X|=\aleph_1$, the [distinct representatives lemma](../../../theorems/distinct-large-representatives.md)
supplies an injective choice $p$. Every block of fixed rank and
height meets each basic set in its labels. Only points of rank
less than $\beta$ can have labels in $F_\beta$, and there are
countably many such points. $\blacksquare$
