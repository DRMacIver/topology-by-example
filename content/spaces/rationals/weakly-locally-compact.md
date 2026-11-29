---
value: false
status: lean
lean: TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
---
## Proof

We show that no compact subset of $\mathbb{Q}$ contains a nonempty open set. A
compact neighbourhood of a point would contain one, so no point has a compact
neighbourhood.

Suppose that $C$ is compact and contains $(a, b) \cap \mathbb{Q}$ with $a < b$
real; every nonempty open subset of $\mathbb{Q}$ contains a set of this form,
namely a ball $B(q, \varepsilon) = (q - \varepsilon, q + \varepsilon) \cap \mathbb{Q}$
about one of its points.
Choose an irrational $r \in (a, b)$, and for $n \ge 1$ let
$U_n = \{q \in \mathbb{Q} : |q - r| > 1/n\}$. The sets $U_n$ are open in
$\mathbb{Q}$, and they cover $\mathbb{Q}$ because $r \notin \mathbb{Q}$. They
increase with $n$, so finitely many of them cover $C$ only if a single $U_n$
does. But $(a, b) \cap \mathbb{Q} \subseteq C$ contains rationals within $1/n$ of
$r$ for every $n$, so no $U_n$ covers $C$. This contradicts the compactness of
$C$. $\blacksquare$

Since [compact spaces are weakly locally compact](../../theorems/compact-implies-weakly-locally-compact.md),
the rationals are not compact. They are countable, hence Lindelöf, since
[countable spaces are Lindelöf](../../theorems/countable-implies-lindelof.md),
so they are not countably compact, since
[countably compact Lindelöf spaces are compact](../../theorems/lindelof-countably-compact-implies-compact.md).
