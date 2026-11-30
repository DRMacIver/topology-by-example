---
name: 'Continuous maps on $\omega_1$ into compact Hausdorff spaces extend'
status: lean
lean: TopologyByExample.OmegaOnePlusOne.exists_continuous_extension
order: 3
---
## Statement

Let $f$ be a continuous map from $\omega_1$ to a compact Hausdorff space $Y$. Then
$f$ extends to a continuous map $g : [0, \omega_1] \to Y$.

## Proof

*Claim: there is $y \in Y$ such that for every neighbourhood $U$ of $y$ there is
$a < \omega_1$ with $f(b) \in U$ for all $b \ge a$.* For $a < \omega_1$ let $C_a$ be the
closure of $f([a, \omega_1))$. These are nonempty closed sets, and any finitely many of
them contain the one with the largest index, so by compactness some point $y$ lies in
every $C_a$. Suppose that the claim fails for $y$ and a neighbourhood $U$ of $y$; we may
take $U$ open. A compact Hausdorff space is completely regular, since
[compact Hausdorff spaces are normal](../../../theorems/compact-t2-implies-normal.md),
[T₁ spaces are R₀](../../../theorems/t1-implies-r0.md) and
[normal R₀ spaces are completely regular](../../../theorems/normal-r0-implies-completely-regular.md).
So there is a continuous $h : Y \to [0, 1]$ with $h(y) = 0$ and $h = 1$ off $U$. By the
result that [continuous functions on $\omega_1$ are eventually constant](../../omega-one/results/eventually-constant.md),
there are $a$ and $c$ with $h(f(b)) = c$ for every $b \ge a$. Since the claim fails,
there is $b \ge a$ with $f(b) \notin U$, so $c = 1$. Since $y \in C_a$, the
neighbourhood $\{z : h(z) < 1/2\}$ of $y$ meets $f([a, \omega_1))$, so $c < 1/2$, a
contradiction.

*The extension.* Put $g = f$ on $\omega_1$ and $g(\omega_1) = y$. Then $g$ is continuous
at every countable ordinal, since $\omega_1$ is open in $[0, \omega_1]$. At the point
$\omega_1$, let $U$ be a neighbourhood of $y$ and choose $a$ as in the claim. The set
$[0, a]$ is [compact](../../omega-one/results/closed-initial-segments-compact.md) and
closed in $\omega_1$, so $\{\omega_1\} \cup (\omega_1 \setminus [0, a])$ is an open
neighbourhood of $\omega_1$ in $[0, \omega_1]$, and $g$ maps it into $U$.
$\blacksquare$
