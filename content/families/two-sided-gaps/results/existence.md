---
name: Existence of a capturing gap
order: 11
status: lean
lean: TopologyByExample.TwoSidedGap.exists_captures_iff
---
## Statement

A gap whose layers capture every infinite subset of $\mathbb N$ exists
if and only if the [tower number is $\aleph_1$](../../../axioms/tower-number-aleph-one.md).

## Proof

*If $\mathfrak t=\aleph_1$.* The
[least length of a tower](../../../theorems/tower-length-initial-ordinal.md)
is then $\omega_1$. Take the [partition with empty initial layers](cleared.md).
Each infinite $D\subseteq\mathbb N$ meets some $H_\alpha$ infinitely often,
since it cannot be almost contained in every tower set. We may increase
$\alpha$ to a positive ordinal, as the $H_\alpha$ increase modulo finite
sets. Then either $D\cap A_\alpha$ or $D\cap B_\alpha$ is infinite. This
gives capture because the initial layers are empty.

*If a capturing gap exists.* Put
$R_\alpha=\mathbb N\setminus(A_\alpha\cup B_\alpha)$.
For $\alpha<\beta$ we have $R_\beta\subseteq^* R_\alpha$.
The infinite set $A_\beta\setminus A_\alpha$ meets $B_\alpha$ only
finitely, since $B_\alpha\subseteq^* B_\beta$. Hence
$R_\alpha\setminus R_\beta$ is infinite. Each $R_\alpha$ is therefore
infinite, and capture precludes an infinite pseudo-intersection of the
$R_\alpha$. These complements form a tower of length $\omega_1$.
The [tower number is uncountable](../../../theorems/tower-number-uncountable.md),
so $\mathfrak t=\aleph_1$. $\blacksquare$
