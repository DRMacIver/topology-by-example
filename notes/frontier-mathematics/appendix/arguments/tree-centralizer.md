# The trivalent tree and the whole centralizer

[Further arguments](../README.md) · Informal working notes

An attempt at the sharpened version of the trivalent tree question. This builds on the [slab construction](tree-actions.md). It needs an independent mathematical check. All claims are informal.

**Proposed theorem.** For every second countable, totally disconnected locally compact Hausdorff group $G$ there exists a minimal Cantor homeomorphism $T$ whose centralizer is topologically isomorphic to $\mathbb Z\times G$, with $T$ corresponding to $(1,1_G)$.

The proof has three goals. Force an automorphism to move a phase coordinate only by an ordinary integer. Once the phase is fixed, force the output at each site to be obtained by reading a single input site at the same time. Finally, force the permutation of input sites to be in $G$.

## Ingredients from the slab construction

Keep the faithful closed action on a countably infinite set $V$ with compact open point stabilizers, and the increasing finite exhaustion $F_j$, now indexed from $j=0$. A slab has binary entries in every column of $V$ and height $L_j$. Use exactly the horizontally gluable $B_j$ induction in [the preceding note](tree-actions.md), with $B_0$ all rows and $L_0=1$. We specify changes to the list of slots of $B_{j+1}$ below. Still require:

* Every $B_{j+1}$ slab consists of $Q_j$ members of $B_j$ in succession, with $L_{j+1}=Q_jL_j$. Take $Q_j$ even.
* Every pattern of two $B_j$ slabs on $gF_j$, for every $g\in G$, appears as an aligned pair in **each** $B_{j+1}$ slab. Use the task-colouring part of the preceding construction for this, as an independent segment, with exactly the same gluing proof.
* Slot 0, indexing the $Q_j$ slots from zero, is an unrestricted $B_j$ slab independent of everything else. Consequently the first horizontal row of any $B_j$ slab can be altered arbitrarily without altering any other entry. Reserve slots 0 through 9 as unrestricted independent slabs.

## Additional segments

Place all the following segments separately at each step $j$, never reusing a slot in another requirement. Arbitrarily many free filler slots may be inserted. All uses of a **test row** below take the first row of a slab in a strictly positive **even** slot whose immediately preceding slot is an unrestricted independent slab. All test rows are distinct and all such preceding slots are distinct. Only the first row of a test slab is constrained. All other rows of the test slab can be chosen as in an arbitrary member of $B_j$, independently of its initial row.

1. Use two test rows and require equality. For a separate pair require one to be the coordinatewise complement of the other. For a separate triple require the third row to be the coordinatewise Boolean intersection of the first two.
2. For every $0\le i<L_j$, allocate three successive unrestricted slabs, with the middle slot $u$ strictly inside the slot range. Require a further test row to copy the row at time $i$ of that middle slab. Do this twice for each $i$, with two different triples and two different targets, using once even and once odd $u$. These are the only constraints on the middle slabs. Neither surrounding slab is used for anything else.
3. List the orbits of finite nonempty ordered tuples from $V$, and use the first $j+1$ orbits at this stage. For each such orbit $\mathcal O\subset V^d$, give it $d$ further test rows, and require that there be no $(v_1,\dots,v_d)\in\mathcal O$ with row $k$ equal to 1 at $v_k$ simultaneously for all $k$. If the same column occurs more than once in a tuple, these are still separate tests on separate rows.

Choose $Q_j$ large enough for all segments and any needed padding. There is no circular bound. The tasks, gluing distance and number of slots they require are calculated from $B_j$, and each other list is finite. These requirements are closed and $G$-invariant. The newly constrained slabs exist because the first row is independent of the rest, the different tests are separate, and all zeros satisfy each orbit prohibition.

The horizontal gluing induction survives these additions. Start the new gluing relation with the one for the task segment, which includes $D_j$. Also relate any two columns occurring together in any one of the finitely many tuple orbits used at this step. This keeps the relation bounded, by exactly the compact-stabilizer argument for the sets $gF_j$. To glue two restrictions on separated sets, use the previous gluing on each constituent $B_j$ separately outside the task segment. Then reset the distinguished first rows in the tests. For Boolean tests extend the inputs arbitrarily from their prescribed values on both sets and compute the outputs. For the copy tests read the already glued middle row. For the orbit tests retain the prescriptions on the two sets and fill all remaining first-row coordinates with zeros. A forbidden tuple of ones could then lie neither across the sets, by separation, nor wholly in one of them, by the original witness. All resets preserve the prescribed values. This proves the induction.

## Phase, minimality and the clock

Let $P=\underset{\longleftarrow}{\lim}\mathbb Z/L_j\mathbb Z$, and use $p\mapsto p+1$ as its odometer map. Write $p_j$ for the representative in $[0,L_j)$. The digit at level $j$ is $(p_{j+1}-p_j)/L_j$. Let $Y$ consist of pairs $(p,x)$ with $p\in P$ and $x$ a binary array as above, such that every time $t$ with $p_j+t=0\bmod L_j$ starts a $B_j$ slab in $x$. Impose this for all $j$. The map $T$ increases phase by one and reads the next row. The compact space $Y$ is nonempty. Any prescribed member of $B_j$ occurs at time zero with phase zero. In fact nest it as the free initial part of successively higher slabs, and take a limit of periodic repetitions, which satisfy all the constraints up to their respective levels. An arbitrary spot in any such prescribed slab can be brought to time zero with its correct lower phase digits by shifting.

Minimality follows from recurrence of aligned pairs. A basic neighbourhood of any point prescribes finitely many columns in a finite time interval and an initial phase residue. Take $j$ large enough to contain the columns in $F_j$, cover the interval length by $L_j$ and include the prescribed residue in $p_j$. A pair of $B_j$ slabs covering the interval appears on these columns at aligned slots in each $B_{j+1}$. Matching the original offset inside that pair also matches the initial residue.

For nonzero $p\in P$, let $b(p)$ be the parity of the first nonzero digit. This is locally constant away from zero. For $p$ outside the countable subgroup of embedded ordinary integers put $c(p)_t=b(p+t)$ for every $t\in\mathbb Z$. Define $X$ as the closure of all
$(p,x,c(p))$ with $(p,x)\in Y$ and $p\notin\mathbb Z$. The shift also acts on the clock. In every limit, the clock at $t$ is $b(p+t)$ whenever $p+t\ne0$. The projection of $X$ onto $Y$ is onto by compactness, nonemptiness and minimality. Over noninteger phases the lift is unique. Every nonempty closed invariant subset maps onto $Y$, hence contains the dense collection of unique lifts. So $X$ is minimal. It is infinite, compact, metrizable, zero-dimensional, and has no isolated points by minimality. Thus it is a Cantor space. Horizontal permutations from $G$ act on it leaving both phase and clock unchanged.

A useful realization rule follows. Any configuration of full slots in one allowable $B_{j+1}$ slab can be tested in $X$ with the correct phase up through residue $p_{j+1}$, by the preceding realization in $Y$ and surjectivity. At times strictly between the ends of that slab the clock is forced by those residues alone, since the residue modulo $L_{j+1}$ is nonzero there.

## Phase displacement is an integer

Let $A$ be any commuting homeomorphism of $X$. Its phase displacement is a continuous invariant function and so is constant, say $\alpha$. Assume $\alpha\notin\mathbb Z$. For arbitrarily large $j$, put $i=(-\alpha)_j$ and consider input positions with residue

$$
p_{j+1}=u L_j+i,\qquad u=2,3,4,5.
$$

They lie inside the initial free segment. The corresponding four output phase residues are multiples of $L_j$ with four consecutive digits modulo $Q_j$. Since $Q_j$ is even and at least ten, among them there are a nonzero even and a nonzero odd digit. At those two positions the output clock at time zero is forced to have opposite values.

For each of the two choices use the realization rule, taking identical triples of $B_j$ slabs surrounding slot $u$ in the two separate realizations. Thus the arrays agree on an interval about zero whose radius tends to infinity. The input phase residues agree through $p_j$, with both phases approaching $-\alpha$. For each fixed clock time $t$, the limiting phase $-\alpha+t$ is nonzero, so the two clocks agree there eventually. The input points thus approach one another, contradicting uniform continuity of the output clock coordinate. This proves the assertion.

After composing with an integer power of $T$, assume $A$ preserves phase. Then it preserves every clock, first on the dense set of noninteger phases and then by continuity.

## An output coordinate is a projection

Fix $v\in V$. Its output bit at time zero is a continuous function with finite discrete range. On the compact subspace $X$ it depends on a phase residue modulo some $L_l$, finitely many columns and finitely many array and clock times, say in $[-r,r]$. Take $j\ge l$ with $L_j>2r+2$.

At the test rows of step $j$ all the relevant clock and phase data are identical. The residue modulo $L_j$ is zero and the central clock bit is zero by the positive even slot. Each other clock bit in the window is determined by a nonzero residue modulo $L_j$. For a given central row $a\in\{0,1\}^V$, the rest of the local input window at a test site lies in the range of choices of the preceding unrestricted slab and the independent remainder of the current slab.

At the equality test we can realize **any two** such local windows with the same central row in one array, by independent choices and the realization rule. The outputs must have equal central rows at the test times because the phase has been preserved, so they are still the equality-test times of the same output slab. Commutation with $T$ gives the same local rule at both. Thus output bit $v$ at **every** test origin is a function $h(a)$ of the central row only. It depends on finitely many columns of $a$. The complement and intersection tests can realize arbitrary input rows. Since outputs satisfy the same tests, $h$ is a Boolean homomorphism to the two-element algebra. It is a coordinate evaluation $h(a)=a_{\sigma(v)}$. Indeed on its finite input algebra exactly one atom must be sent to 1.

Now take any input point and time zero, with offset $i=p_j$ inside its current slab. Place the actual preceding, current and following $B_j$ slabs into a copy triple for offset $i$. The entire local array window is reproduced at its source position. The phase residue read by the rule agrees. At most one clock position in the window has residue zero modulo $L_j$. If this happens it is either the start of the middle slab or the start of the following slab. At our disposal are two choices giving either parity to the relevant slot, so even that clock bit can be matched, including at a possible singular input phase. The other clock positions agree automatically.

The output must preserve the equality of that row and its target test row. We already know how output bit $v$ is computed on the target. Thus on the original arbitrary input the output bit reads precisely column $\sigma(v)$ at time zero. Shifting gives the same at all times. Applying this argument also to the inverse shows that $\sigma$ is a permutation, since all binary rows occur.

## The permutation and the topology

For a tuple $(v_1,\dots,v_d)$ choose a stage that tests its orbit. Suppose $(\sigma(v_1),\dots,\sigma(v_d))$ does not lie in this orbit. At the input test rows use one-hot vectors, the $k$-th with its sole 1 at $\sigma(v_k)$. This is allowed by the orbit prohibition, but the output now has 1 simultaneously along the forbidden tuple. Therefore $\sigma$ preserves every orbit of finite tuples. It agrees on every finite set with some member of $G$, so belongs to $G$ by closedness. The coordinate convention makes the associated homeomorphism the action of $\sigma^{-1}$.

This proves that the centralizer consists precisely of $T^n h_g$, using $h_g$ for the horizontal action. The factors commute and intersect trivially by the phase displacement. The action of $G$ is a topological embedding in the uniform topology, by the argument with arbitrary input rows in the earlier note. To see that the integer factor is discrete in the product identification we need more than the phase displacement, since integers can tend to zero in $P$. Fix a column $v$. For every $n\ne0$ and $g$, there is an input on which $T^n h_g$ changes the value at $v$ at time zero. Use an aligned pair of slabs of height greater than $|n|$ and place the two inspected coordinates on opposite sides of the seam with the later one at the first row of the second slab. Set that later value freely to disagree. Such an aligned pair is realized on both required columns by recurrence, choosing $j$ large enough to include them in $F_j$. It follows that the subgroup $G$ contains an identity neighbourhood in the centralizer. This gives the asserted topological direct product.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
