---
name: Cantor injection into a perfect complete metric set
kind: general
status: lean
lean: Perfect.exists_nat_bool_injection
concerns:
  spaces:
  - complete-erdos-space
---
## Statement

A nonempty perfect subset $C$ of a complete metric space $X$ admits a continuous
injection from the Cantor space $\{0, 1\}^{\mathbb{N}}$ (with the product
topology of the discrete topology on $\{0, 1\}$) into $X$ whose image lies in
$C$. A subset of a space is *perfect* if it is closed and has no isolated points.

## Proof

We construct recursively, for each $n \in \mathbb{N}$ and each finite binary
word $w \in \{0, 1\}^n$, an open subset $U_w$ of $X$ such that $U_w \cap C \ne \emptyset$,
$\operatorname{diam}(U_w) \le 2^{-n}$, and for every $w \in \{0, 1\}^n$ the
closures $\overline{U_{w0}}$ and $\overline{U_{w1}}$ are disjoint subsets of
$U_w$.

For the empty word at level $0$, choose a point $x \in C$ and set
$U_\emptyset = B(x, 1/2)$, so $\operatorname{diam}(U_\emptyset) \le 1 = 2^0$.
Given $U_w$ at level $n$ with $U_w \cap C \ne \emptyset$, choose $x_0 \in U_w \cap C$.
Because $C$ has no isolated points and $U_w$ is an open neighbourhood of $x_0$
in $X$, there exists a second point $x_1 \in (U_w \cap C) \setminus \{x_0\}$.
Choose $r > 0$ with $r < \min\{2^{-(n+2)}, d(x_0, x_1)/3\}$ small enough that
$\overline{B(x_0, r)} \subseteq U_w$ and $\overline{B(x_1, r)} \subseteq U_w$,
and put $U_{w0} = B(x_0, r)$ and $U_{w1} = B(x_1, r)$. Then $\overline{U_{w0}}$
and $\overline{U_{w1}}$ are disjoint subsets of $U_w$, both meet $C$, and each
has diameter at most $2r \le 2^{-(n+1)}$.

For each sequence $s \in \{0, 1\}^{\mathbb{N}}$, let $s|_n \in \{0, 1\}^n$ be
its prefix of length $n$ and set $F_n(s) = \overline{U_{s|_n}} \cap C$. Since
$C$ is closed in $X$, the sets $F_n(s)$ form a decreasing sequence of nonempty
closed subsets of $X$ with $\operatorname{diam}(F_n(s)) \le 2^{-n} \to 0$. By
completeness of $X$, $\bigcap_{n \in \mathbb{N}} F_n(s)$ consists of a single
point $f(s) \in C$.

If $s, t \in \{0, 1\}^{\mathbb{N}}$ are distinct and first differ at index $n$
with common prefix $w = s|_n = t|_n$, then $f(s)$ and $f(t)$ lie in the
disjoint sets $\overline{U_{w0}}$ and $\overline{U_{w1}}$, so $f$ is injective.
If $s$ and $t$ agree on the first $n$ coordinates, then both $f(s)$ and $f(t)$
belong to $\overline{U_{s|_n}}$, so $d(f(s), f(t)) \le 2^{-n}$. Since sets of
sequences with a prescribed finite prefix form a neighbourhood base in
$\{0, 1\}^{\mathbb{N}}$, $f$ is continuous. $\blacksquare$
