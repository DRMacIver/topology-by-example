# When 𝔰 < 𝔟, a space that is not pseudoradial for the βℕ route

The [Lean results](../../deferred-proofs/beta-cubes.md) verify the construction when 𝔰 < 𝔟. A separate agent checked items 1 to 8 and all 33 sum coordinates of the product, by hand. The section on 𝔟 ≤ 𝔰 at the end has not been checked.

This gives [space (a)](README.md) only when 𝔰 < 𝔟. The case 𝔟 ≤ 𝔰, which includes CH, is open. Y is never countably tight.

## Construction (ZFC)

Let J be a set of size κ, 𝔰 ≤ κ ≤ c, and L = J × {0,1}. Identify a function J → {0,1} with its graph, a subset of L. Let

    Y = L ⊔ {e} ⊔ {c_l : l ∈ L} ⊔ {∅} ⊔ 2^J.

- The points l ∈ L and e are isolated. The least neighbourhood of c_l is {c_l, l, e}.
- For s = ∅ or s ∈ 2^J the basic neighbourhoods are N(G) = Y ∖ cl G, for finite G ⊂ L with G ∩ s = ∅. So N(G) contains e, ∅, all l and c_l with l ∉ G, and the t ∈ 2^J with t ∩ G = ∅.

The point ∅ lies in every neighbourhood of every function. So the points that are not isolated do not form a T₁ subspace.

## Properties

1. *Spectral*, so k₂, coherent, sober and compact. The patch topology is that of 2^J and the one-point compactification at ∅ of the other points, which are isolated in it.
2. *Not pseudoradial.* 2^J has its usual topology and is closed in Y, since {(p,0),(p,1)} excludes every function. As κ ≥ 𝔰 it contains a sequence without convergent subsequences. Its
   range D is infinite, countable and not closed, as an infinite countable compact Hausdorff space has a nontrivial convergent sequence. D is radially closed: a transfinite sequence in D of
   uncountable cofinality is constant on a cofinal set, and one of countable cofinality has a cofinal ordinary subsequence.
3. *At most five orbits*, by permutations of J and flips of values.
4. *Semiregular, locally connected, Baire, density at most c, countable π-character, at most 2^c points.* All basic open sets are regular open, c_l joins l to e, and e is in every neighbourhood of
   each point of {∅} ∪ 2^J and of each c_l.
5. *Countable-dimensional*: the five pieces are zero-dimensional.
6. *α₄ if κ < 𝔟*, since the character is at most κ. If κ ≥ 𝔟 it fails: take an unbounded family of increasing f_α (α < 𝔟), and let x_{n,m}(α) = 1 iff m ≤ f_α(n), with
   countably many more coordinates to make the points distinct. A set that meets infinitely many columns and converges to 0 would give a function dominating every f_α.
7. *No copy of βℕ if κ < c*, since βℕ has weight c.
8. *The compact-open topology makes the homeomorphism group a topological group.* A homeomorphism h fixes e and maps L onto L, as cl{e} contains every non-isolated point and no cl{l}
   does. So h(N(G)) = N(h(G)). If h(K) ⊂ V for K compact, with V a finite union of basic sets, then every h' that agrees with h at finitely many suitable leaves has h'(K) ⊂ V.
   So this is the topology of pointwise convergence on the discrete set L.

## Conclusion

Take κ = 𝔰 and P = product(open-extension(Y), marked-sign-triples). In ZFC, P is connected, is not pseudoradial, and has the neutral value at every other coordinate of the βℕ version
except possibly two:

- alpha-4 holds exactly when 𝔰 < 𝔟;
- P has no copy of βℕ exactly when 𝔰 < c, which follows from 𝔰 < 𝔟.

So P is [space (a)](README.md) exactly when 𝔰 < 𝔟. Two values need an argument other than the obvious product theorem. For k₂ use
`well-filtered-coherent-core-compact-implies-k2-space`, and for βℕ use the weight.

## What the construction reduces the problem to

The same construction works for any closed subset K of the product space P(L) in place of 2^J, with |L| ≤ c, if a group acts on L, preserves K, and has finitely many orbits on both. Two
provisos: L itself must not be in K (add a label that lies in no member of K if necessary), since otherwise the open extension is not semiregular; and if ∅ is in K it is not added again.
So it is enough that K, with the topology "avoid finitely many labels", is α₄, countable-dimensional and not pseudoradial, and is countably tight or has no copy of βℕ. Item 8 holds for every K.

## The case 𝔟 ≤ 𝔰, starting with CH (unchecked)

No example and no impossibility proof. What the attempts show:

1. *The bad sequence needs a large orbit.* Assume CH, and let X be k₂ with finitely many orbits. Let D be the range of a sequence with no convergent subsequence and with a cluster point given by a
   continuous map f from βℕ. Only c traces of neighbourhood filters on D would occur if D lay in orbits with at most c points in total and homeomorphisms moved the limit points of D into finitely
   many orbits (a point h(p) has on D the trace that p has on h⁻¹(D)). For each trace the set of u ∈ N* that contain it is closed. These sets cover N*, and under CH ω₁ nowhere dense sets do not. So one
   contains B* for an infinite B, and B converges. Hence some orbit that meets D has more than c points.
2. *Long chains are excluded.* In a countable-dimensional space the specialisation order has no uncountable chain. Labels indexed by an uncountable linear order, with the cuts added as points, give such a
   chain. This rules out recursions of length ω₁ that refine one tree of labels and keep all its cuts.
3. *Cosets with countably many levels fail.* Let the labels be the cosets of subgroups H_i of a group. If there are only countably many H_i, a diagonal argument gives every sequence a subsequence
   which, for each i, is eventually in one coset of H_i or meets each coset finitely often. It converges if the corresponding limit is a point of K. So uncountably many subgroups are needed. If they are commensurable,
   K contains an infinite compact group of uncountable weight, and α₄ fails there under CH.

So a recursion of length ω₁ must use uncountably many labels without long chains, without a translation group of this kind, and with more than c points in the orbit of the bad sequence.
No such design is known here. An example under CH would also leave the rest of the case 𝔟 ≤ 𝔰 open.

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
The formalisation update was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
