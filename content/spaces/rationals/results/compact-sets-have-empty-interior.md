---
name: Compact sets have empty interior
status: lean
lean: Rat.interior_compact_eq_empty
order: 1
---
## Statement

Every compact subset of $\mathbb{Q}$ has empty interior.

## Proof

Let $C \subseteq \mathbb{Q}$ be compact, and suppose that its interior is
nonempty. Every nonempty open subset of $\mathbb{Q}$ contains a ball
$B(q, \varepsilon) = (q - \varepsilon, q + \varepsilon) \cap \mathbb{Q}$ about
one of its points, so $C$ contains $(a, b) \cap \mathbb{Q}$ for some real
$a < b$. Choose an irrational $r \in (a, b)$, and for $n \ge 1$ let
$U_n = \{q \in \mathbb{Q} : |q - r| > 1/n\}$. The sets $U_n$ are open in
$\mathbb{Q}$, and they cover $\mathbb{Q}$ because $r \notin \mathbb{Q}$. They
increase with $n$, so finitely many of them cover $C$ only if a single $U_n$
does. But $(a, b) \cap \mathbb{Q} \subseteq C$ contains rationals within $1/n$ of
$r$ for every $n$, so no $U_n$ covers $C$. This contradicts the compactness of
$C$. $\blacksquare$
