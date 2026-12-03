---
name: Indecomposability
status: lean
lean: TopologyByExample.DyadicSolenoid.indecomposable
---
## Statement

The dyadic solenoid $\Sigma_2$ is *indecomposable*: it cannot be written as the union of two
proper compact connected subsets.

## Proof

We apply the
[inverse-limit criterion for indecomposability](../../../theorems/indecomposable-inverse-limit-criterion.md)
to the continuous surjection $q : \mathbb{T} \to \mathbb{T}$, $q(z) = z^2$.

Suppose compact connected sets $A, C \subseteq \mathbb{T}$ satisfy $A \cup C = \mathbb{T}$
and $q(A) \ne \mathbb{T}$; we show that $q(C) = \mathbb{T}$. Choose $a \in \mathbb{T} \setminus q(A)$
and a square root $u \in \mathbb{T}$ with $u^2 = a$. Then $A$ contains neither $u$ nor $-u$,
so the continuous real-valued function $z \mapsto \operatorname{Im}(z/u)$ never vanishes on
$A$ (for $z \in \mathbb{T}$, $\operatorname{Im}(z/u) = 0$ precisely when $z = \pm u$). Since
$A$ is connected, $\operatorname{Im}(z/u)$ has constant sign on $A$ (either strictly positive
on $A$ or strictly negative on $A$).

Because $A \cup C = \mathbb{T}$, the set $C$ must contain the entire opposite closed
semicircle, either $\{z \in \mathbb{T} : \operatorname{Im}(z/u) \le 0\}$ or
$\{z \in \mathbb{T} : \operatorname{Im}(z/u) \ge 0\}$. Every $w \in \mathbb{T}$ has two
antipodal square roots $\pm v \in \mathbb{T}$, which satisfy
$\operatorname{Im}((-v)/u) = -\operatorname{Im}(v/u)$, so at least one of them lies in that
closed semicircle and hence in $C$. Therefore $q(C) = \mathbb{T}$, verifying the criterion.
$\blacksquare$
