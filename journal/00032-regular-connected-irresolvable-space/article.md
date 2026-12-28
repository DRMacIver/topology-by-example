A topological space is *resolvable* if it can be partitioned into two dense subsets, and *irresolvable* otherwise. Edwin Hewitt introduced the notion in 1943 and showed that many familiar spaces—including locally compact Hausdorff spaces and first-countable spaces without isolated points—are resolvable. Ten years later, K. Padmavally constructed a connected irresolvable Hausdorff space, raising the question of how much separation a connected irresolvable space can enjoy.

In their 1996 survey on resolvability, W. W. Comfort and S. García-Ferreira asked whether an infinite Tychonoff connected irresolvable space exists, and O. I. Pavlov highlighted the regular case as the opening problem of his chapter in *Open Problems in Topology II* (2007):

- **Pavlov's Question 1 (TBE-OP-0075):** Does there exist an infinite regular $T_1$ connected irresolvable topological space?

A theorem of C. Costantini (2005) shows that every crowded regular *locally* connected space is $\omega$-resolvable, so any regular connected irresolvable example must fail to be locally connected. More recently, A. E. Lipin (2024) introduced a coordinate-modification technique in Tychonoff cubes to construct, under cardinal-arithmetic hypotheses, Tychonoff and regular pseudocompact connected spaces failing higher resolvability bounds.

### The main result

In this paper we answer Pavlov's Question 1—and Comfort and García-Ferreira's stronger Tychonoff question—in the affirmative in $\mathsf{ZFC}$: **there exists an infinite dense connected irresolvable subspace $X$ of the Tychonoff cube $[0,1]^{2^{\mathfrak{c}}}$.**

Because every subspace of a Tychonoff cube is Tychonoff, $X$ is automatically completely regular and $T_1$, and in particular regular and $T_1$. Its cardinality is at most $\mathfrak{c}$.

### How the proof works

The construction builds a matrix of points indexed by a continuum-sized set $R$ of rows and $\kappa = 2^{\mathfrak{c}}$ coordinates, one coordinate for each subset (two-colouring) of $R$, so that the resulting set of rows $X \subseteq [0,1]^\kappa$ is simultaneously dense, connected, and irresolvable:

1. **Connectedness from countable projections.** In any Tychonoff cube $[0,1]^I$, the countable chain condition implies that the closure of every open set depends on at most countably many coordinates. It follows that if $C \subseteq [0,1]^I$ is dense and connected, and $X \subseteq [0,1]^I$ reproduces every countable projection of every point of $C$, then $X$ is itself dense and connected.
2. **A countably independent raw matrix.** We fix a continuum-sized set $R$ of rows and $2^{\mathfrak{c}}$ labels $\Lambda = \mathcal{P}(\mathbb{R})$, together with a raw matrix $\rho : R \times \Lambda \to [0,1]$ such that on any countable set of labels, every assignment of values in $[0,1]$ is realised by some row.
3. **Transfinite coordinate modification.** Enumerating all subsets $f(\alpha) \subseteq R$ for $\alpha < 2^{\mathfrak{c}}$, we define column $\alpha$ inductively using a fresh label $s_\alpha \in \Lambda$ and maintain a growing connected set $\operatorname{Core}(\alpha)$ of finitely supported points whose countable projections—together with arbitrary raw values on countably many unused labels—are realised by rows. At stage $\alpha$, after reserving at most $\max(\mathfrak{c}, |\alpha|) < 2^{\mathfrak{c}}$ labels to decide colour realisability at every point of $\operatorname{Core}(\alpha)$, we find a nonempty basic open region $V$ and a colour $B_\alpha \in \{f(\alpha), R \setminus f(\alpha)\}$ such that points in $\operatorname{Core}(\alpha) \cap V$ can be realised by rows in $B_\alpha$. Adapting Lipin's modification, we set coordinate $\alpha$ of row $r$ to $0$ when $r$ lands in $V$ with the wrong colour $r \notin B_\alpha$, and to $\rho(r, s_\alpha)$ otherwise.
4. **Simultaneous connectedness and irresolvability.** The open set $W_\alpha = V \cap \{x : x(\alpha) \neq 0\}$ is nonempty and contains only images of rows in $B_\alpha$, which kills the two-colouring $f(\alpha)$ as a potential resolution of $X$. Meanwhile, for every point $p \in \operatorname{Core}(\alpha)$ that avoids the wrong-colour trap in $V$, rows matching $p$ on countably many earlier coordinates automatically avoid the zeroing rule and can take any prescribed value $t \in [0,1]$ at coordinate $\alpha$, allowing us to attach the full vertical segment $\{p[\alpha \mapsto t] : t \in [0,1]\}$ to the connected auxiliary set. After all $2^{\mathfrak{c}}$ stages, the final connected set $C = \operatorname{Core}(2^{\mathfrak{c}})$ is dense in $[0,1]^{2^{\mathfrak{c}}}$ and every countable projection of $C$ is realised in $X$, making $X$ dense and connected.

### Stronger examples

Pavlov (2007) also asked for connected irresolvable spaces with further properties. The answers known so far are negative, and [a survey article](https://topologybyexample.com/journal/00063/) discusses them further and gives additional references.

- **Lindelöf (Pavlov's Question 2; TBE-OP-2664).** No infinite regular $T_1$ connected Lindelöf space is irresolvable. This follows from theorems of Filatova (2005) and of Juhász, Soukup and Szentmiklóssy (2015).
- **Feebly compact or pseudocompact (Pavlov's Questions 10 and 11, the second going back to Comfort and García-Ferreira; TBE-OP-2232 and TBE-OP-1390).** If $V = L$, then every infinite connected space that is regular $T_1$ and feebly compact, or Tychonoff and pseudocompact, is resolvable. This follows from work of Kunen, Szymański and Tall (1986). It is open whether such a space can consistently exist, and a proof that it can would need at least a measurable cardinal.

Two questions remain open in $\mathsf{ZFC}$: whether an infinite connected irresolvable space can be normal and $T_1$ (TBE-OP-11246, new), and whether there is an infinite regular $T_1$ connected MI-space, that is, one without isolated points in which every dense subset is open (Arhangel'skii and Collins; TBE-OP-1372).
