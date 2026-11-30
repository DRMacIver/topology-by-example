---
property: second-countable
value: true
when: [embeds-in-reals]
status: lean
lean: TopologyByExample.RightOrderTopologies.secondCountableTopology
---
Let $f \colon X \to \mathbb{R}$ be strictly increasing. We find a countable set $D \subseteq X$
such that whenever $a < x$ in $X$ there is $d \in D$ with $a \le d < x$. Then $X$ together with
the rays $(d, \to)$, $d \in D$, is a countable base: if $U$ is open and $x \in U$, then either
$U = X$, or $U$ contains a ray $(a, \to)$ with $a < x$ (the rays $(a, \to)$ and $X$ form a base,
since an intersection of finitely many rays is a ray); in the second case choose $d \in D$ with
$a \le d < x$, so that $x \in (d, \to) \subseteq (a, \to) \subseteq U$.

*Points with an immediate successor.* Let $J$ be the set of $a \in X$ for which some $x > a$ has
no point of $X$ strictly between $a$ and $x$; for each such $a$ fix such an $x = a^+$ and a
rational $q_a$ with $f(a) < q_a < f(a^+)$. If $a < b$ in $J$, then $a^+ \le b$, since no point lies
strictly between $a$ and $a^+$; so $q_a < f(a^+) \le f(b) < q_b$. Thus $a \mapsto q_a$ is
injective, and $J$ is countable.

*Other points.* For each pair of rationals $p < q$ for which some $y \in X$ has
$p < f(y) < q$, choose one such $y = y_{p,q}$. These countably many points form a set $E$.

Let $D = J \cup E$, a countable set. Let $a < x$. If no point of $X$ lies strictly between $a$ and
$x$, then $a \in J$, and $d = a$ will do. Otherwise let $a < y < x$. Since $f$ is strictly
increasing, $f(a) < f(y) < f(x)$; choose rationals $p, q$ with $f(a) < p < f(y) < q < f(x)$. Then
$y_{p,q}$ exists, and $f(a) < p < f(y_{p,q}) < q < f(x)$, so $a < y_{p,q} < x$, since $f$ is
strictly increasing on a linear order. So $d = y_{p,q}$ will do. $\blacksquare$
