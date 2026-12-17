In his landmark 1981 paper *Functors and uncountable powers of compacta*, E. V. Shchepin introduced the class of **normal functors** on the category $\mathbf{Comp}$ of compact Hausdorff spaces and continuous maps. Classical examples include the Vietoris hyperspace functor $\exp$, the space of Radon probability measures $P$, the superextension functor $\lambda$, and finite or countable power functors. Normal functors preserve compact Hausdorffness, embeddings, surjections, infinite weight, singletons, the empty space, intersections of closed sets, preimages of closed sets, and directed inverse limits.

Two regularity properties play a central role in Shchepin's spectral theory of normal functors:

- A functor $F : \mathbf{Comp} \to \mathbf{Comp}$ is **open** if it maps every continuous open surjection $f : X \to Y$ to an open map $F(f) : F(X) \to F(Y)$.
- A functor $F : \mathbf{Comp} \to \mathbf{Comp}$ is **bicommutative** if it preserves bicommutative squares—commutative squares $h \circ f = u \circ g$ whose characteristic map $(f, g) : X \to Y \times_T Z$ into the pullback is surjective.
- Strengthening both at once, $F$ is **open-bicommutative** if it preserves open-bicommutative squares, where the characteristic map into the pullback is both surjective and open.

Shchepin showed that every normal open functor is bicommutative, and asked whether the converse holds. In *Problems from the Lviv topological seminar* (*Open Problems in Topology II*, 2007, Chapter 60, p. 664), T. Banakh, B. Bokalo, I. Guran, T. Radul, and M. Zarichnyi highlighted two consecutive questions on this boundary:

- **Question 5.1 (Shchepin's problem, TBE-OP-0587):** Is every normal bicommutative functor on $\mathbf{Comp}$ an open functor?
- **Question 5.2 (Radul and Zarichnyi, TBE-OP-3044):** Is every normal open functor on $\mathbf{Comp}$ necessarily open-bicommutative?

### The main results

In this paper we answer both questions in the negative in $\mathsf{ZFC}$ using a single elementary family of functors. For any finite nonempty label set $D$, define $F_D(X)$ to be the space of tuples $((K_d)_{d \in D}, (x_n)_{n \in \mathbb{N}}) \in \exp(X)^D \times X^{\mathbb{N}}$ such that every marked point $x_n$ lies in every compact set $K_d$, with continuous maps acting by direct images on compact sets and coordinatewise on the marks.

1. **Every $F_D$ is normal and bicommutative.** The incidence constraints $x_n \in K_d$ cut out a closed subspace of $\exp(X)^D \times X^{\mathbb{N}}$, and for any bicommutative square, matching compact sets lift via intersected preimages $f^{-1}(A_d) \cap g^{-1}(B_d)$ while each matching pair of marks lifts simultaneously through the surjective characteristic map.
2. **Two compact sets break openness (TBE-OP-0587).** For $|D| = 2$, consider the open surjection $q : \{0, 1, 2\} \to \{0, 1\}$ collapsing $1$ and $2$ to $1$. Fixing the two compact sets to be $K_0 = \{0, 1\}$ and $K_1 = \{0, 2\}$ defines an open subset of $F_2(\{0, 1, 2\})$ in which every mark is forced to equal $0$, because $K_0 \cap K_1 = \{0\}$. Under $q$, both sets map onto $\{0, 1\}$, so the image is a single point $(( \{0, 1\}, \{0, 1\} ), (0, 0, \dots))$ inside a copy of the Cantor space $\{0, 1\}^{\mathbb{N}}$ in $F_2(\{0, 1\})$. No singleton in $\{0, 1\}^{\mathbb{N}}$ is open, so $F_2(q)$ is not open.
3. **One compact set is open but breaks open-bicommutativity (TBE-OP-3044).** For $|D| = 1$, there is no intersection between distinct compact sets to enlarge under a quotient map, and a Vietoris-shrinking argument shows that $F_1$ preserves all open continuous maps. Yet on the open-bicommutative pullback square of two copies of $\{0, 1\}$ over a point, fixing the single compact set in $\{0, 1\} \times \{0, 1\}$ to be the diagonal $\Delta = \{(0, 0), (1, 1)\}$ is an open condition that forces the two projected mark sequences in $\{0, 1\}^{\mathbb{N}}$ to agree at every coordinate $n \in \mathbb{N}$. Because no basic open neighbourhood in the product topology on $\{0, 1\}^{\mathbb{N}}$ can constrain infinitely many coordinates at once, the image under the characteristic map fails to be open.

### Why finite discrete spaces suffice

It is a classical fact in Shchepin's theory that a normal functor is open if and only if it is bicommutative and preserves openness of surjections between finite discrete spaces. Any counterexample to Shchepin's problem must therefore already fail openness on a map between finite spaces. The functor $F_D$ achieves this by pairing a finite hyperspace condition (which is clopen on finite discrete spaces) with a countable product of marked points (which produces a non-discrete Cantor space even on a two-point space).
