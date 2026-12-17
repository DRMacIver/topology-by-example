If two Tychonoff spaces $X$ and $Y$ have homeomorphic spaces of continuous real-valued functions $C_p(X) \cong C_p(Y)$ in the topology of pointwise convergence, and $X$ is Lindelöf, must $Y$ also be Lindelöf? More generally, must $X$ and $Y$ have the same Lindelöf degree $l(X) = l(Y)$?

Two Tychonoff spaces $X$ and $Y$ are *$t$-equivalent* if $C_p(X)$ and $C_p(Y)$ are homeomorphic, and *$l$-equivalent* if $C_p(X)$ and $C_p(Y)$ are *linearly* homeomorphic. In 1998, Velichko proved that the Lindelöf property is preserved under $l$-equivalence, and in 2001 Bouziad extended this to the full Lindelöf degree $l(X)$. Under general $t$-equivalence—where no linearity or uniform structure is available—Okunev showed that stronger Lindelöf-type classes such as $\sigma$-compact spaces, $K$-analytic spaces, and Lindelöf $\Sigma$-spaces are preserved, but whether the Lindelöf property itself or the Lindelöf degree $l(X)$ is a $t$-invariant remained a major open problem posed by Arhangel'skii (recorded in his 1992 monograph, the *Encyclopedia of General Topology*, and Tkachuk's *A $C_p$-Theory Problem Book*, Vol. 4, Open Problem 4.2.6).

### The main result

In this paper we present a complete $\mathsf{ZFC}$ proof—contributed by Evgenii Pavlov—that **$t$-equivalence preserves every infinite bound on the Lindelöf degree** of Tychonoff spaces: for any $t$-equivalent Tychonoff spaces $X$ and $Y$ and any infinite cardinal $\kappa$,

$$
l(X) \le \kappa \implies l(Y) \le \kappa.
$$

Applying this in both directions shows that the Lindelöf degree floored at $\aleph_0$ is a $t$-invariant (TBE-OP-0229):

$$
C_p(X) \cong C_p(Y) \implies \max(\aleph_0, l(X)) = \max(\aleph_0, l(Y)).
$$

In particular, setting $\kappa = \aleph_0$ settles the countable case affirmatively: if $X$ and $Y$ are $t$-equivalent Tychonoff spaces and $X$ is Lindelöf, then $Y$ is Lindelöf (TBE-OP-0077).

### The core idea: separating Stone–Čech remainders via reverse pivot switches

The proof uses a finite-control-set and compatible coordinate-model mechanism to separate $Y$ from compact subsets of its Stone–Čech remainder $\beta Y \setminus Y$:

1. **Separating compact remainders bounds $l(Y)$.** Given an open cover $\mathcal{U}$ of $Y$, extend its members to open sets in $\beta Y$ whose complement is a compact subset $P \subseteq \beta Y \setminus Y$. If a family $D \subseteq C(\beta Y, \mathbb{R})$ of cardinality at most $\kappa$ separates $Y$ from $P$, then mapping $\beta Y$ into the Tychonoff cube $[0,1]^D$—which has weight at most $\kappa$—covers the open complement of the image of $P$ by at most $\kappa$ basic closures. Pulling each basic closure back to $\beta Y$ yields a compact set covered by finitely many members of $\mathcal{U}$, producing a subcover of $Y$ of size at most $\kappa$.
2. **At most $\kappa$ switches refute any reverse label on $X \times P$.** Fix a compact remainder set $P \subseteq \beta Y \setminus Y$ and a candidate reverse pivot label $(u, v, k, \delta, b)$ for the rescaled inverse homeomorphism $C_p(Y) \to C_p(X)$. For each point $(x, p) \in X \times P$, continuity of the inverse at $u$ depends on only a finite subset of $Y$, which is disjoint from $p$; a Urysohn switch on $\beta Y$ vanishing on that finite set and equal to $1$ at $p$ therefore refutes the label on an open neighborhood of $(x, p)$ in $X \times P$. Because $l(X) \le \kappa$ and $P$ is compact, the product $X \times P$ has Lindelöf degree at most $\kappa$, so at most $\kappa$ switches suffice to refute the label simultaneously across all of $X \times P$.
3. **Closure under selected switches forces separation.** Iteratively closing compatible coordinate families of cardinality at most $\kappa$ under algebraic operations, the homeomorphism $C_p(X) \xrightarrow{\sim} C_p(Y)$, and the selected switch families for all pairs $(u, v)$ seen so far yields a family $D \subseteq C(\beta Y, \mathbb{R})$ of size at most $\kappa$ containing all refuting switches for every label formed from the final algebra. Yet every actual point $y \in Y$ admits a reverse pivot label witnessed by some $x \in X$ via minimal finite control sets. Since every such label is refuted on $P$ by a coordinate already in $D$, no point of $Y$ can share its $D$-coordinates with any point of $P$.
