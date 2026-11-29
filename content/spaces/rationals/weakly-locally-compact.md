---
value: false
status: lean
lean: TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
---
## Proof

We show that no compact set $K \subseteq \mathbb{Q}$ contains a nonempty open
set. Suppose that $K$ is compact and contains $(a, b) \cap \mathbb{Q}$ with
$a < b$ real. Choose an irrational $r \in (a, b)$. The sets
$U_n = \{q \in \mathbb{Q} : |q - r| > 1/n\}$, $n \ge 1$, are open in
$\mathbb{Q}$ and cover $\mathbb{Q}$, since $r \notin \mathbb{Q}$. They increase
with $n$, so finitely many of them cover $K$ only if a single $U_n$ does. But
$(a, b) \cap \mathbb{Q} \subseteq K$ contains rationals within $1/n$ of $r$, so
no $U_n$ covers $K$. This contradicts compactness. $\blacksquare$

So the rationals are not compact, since
[compact spaces are weakly locally compact](../../theorems/compact-implies-weakly-locally-compact.md),
and, being Lindelöf, not countably compact, since
[countably compact Lindelöf spaces are compact](../../theorems/lindelof-countably-compact-implies-compact.md).
