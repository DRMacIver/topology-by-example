# R2-P: does k2-Hausdorff + compact open basis imply Hausdorff?

Notation: cob = has a basis of compact open sets; k2H = k2-Hausdorff; US = unique sequential limits;
WH = weak Hausdorff; "map" = continuous map; a pair x != y is *inseparable* if every neighbourhood
of x meets every neighbourhood of y. k2H spaces are T1 (k2H => US => T1).

**Summary.** The central question (cob + k2H => T2?) is still **open**. Settled here: the KC variants
(they are impossible, by a one-line argument), the US variants (a space exists), the reduction of
the WH variant to the k2H one, two general lemmas, a strengthening of G1, and a side example. Every
attempted counterexample family dies on one obstruction, the "depth" construction of section 3,
and every attempted proof dies on the same point. Both are recorded below, so that the next
attempt can start from them.

## 1. Settled variants

**1.1 KC (impossible).** Let X be KC and locally compact, meaning every point has a neighbourhood
base of compact sets (cob is a special case). KC => T1. Given x != y, take a compact
neighbourhood K of x with y not in K. K is closed, so int K and X \ K separate x and y. Hence
cob + KC => T2 and locally-compact + KC => T2. For core-compact + KC, see 4.3.

**1.2 US (space).** The recorded `double-ultrafilter` (βN with a free ultrafilter p doubled) is cob
(two open copies of βN), and hence locally compact and core-compact. It is sequentially discrete,
hence US, and it is not T2. This settles cob/locally-compact/core-compact + US + not-T2. (It is
not k2H and not WH: see F-compact-open-basis.md, section D.)

**1.3 WH.** WH => k2H (recorded: pi-Base T229, Rezk Prop. 11.2). So a positive answer for k2H
gives one for WH. A counterexample for WH needs more than one for k2H. In a cob WH space that is
not T2, a compact open U containing x but not an inseparable partner y is never the image of a
compact Hausdorff space: such an image would be closed, and then U and X \ U would separate x and
y. The WH question is **open** as well.

## 2. General lemmas (proved)

**Lemma 2.1 (k-isolated points).** Call w in X *k-isolated* if f^{-1}(w) is open for every map
f : K -> X from a compact Hausdorff K. Equivalently, w is isolated in every compact Hausdorff image
that contains it. Suppose X is T1 and any two distinct non-k-isolated points have disjoint
neighbourhoods. Then X is k2H.

*Proof.* Let f, g : K -> X, let Z be their coincidence set, and suppose z is in cl Z \ Z.
- If f(z) = w is k-isolated, then N = f^{-1}(w) is an open neighbourhood of z, and Z ∩ N =
  g^{-1}(w) ∩ N is closed in N. Since z is in cl(Z ∩ N), z is in g^{-1}(w), so g(z) = f(z), a
  contradiction. The case where g(z) is k-isolated is symmetric.
- Otherwise f(z) and g(z) have disjoint neighbourhoods P and Q. Then f^{-1}P ∩ g^{-1}Q is a
  neighbourhood of z that misses Z. ∎

**Lemma 2.2 (compact Hausdorff images in a T1 space are finite iff those of βω are).** Let X be T1.
If some compact Hausdorff image f(K) ⊆ X is infinite, pick an infinite discrete set D ⊆ K on which
f is injective. Then f extended over βD -> cl D gives a map βω -> X with infinite image. If every
compact Hausdorff image is finite, then every map from a compact Hausdorff space is locally
constant (a finite T1 space is discrete), so X is k2H by 2.1. With cob this route cannot reach a
non-discrete X: a compact open set U is not Hausdorff, and must still contain no infinite image of
βω.

**Lemma 2.3 (the depth construction; strengthens G1).** Let X be T1. Let p be in X, let H0 = X \ {p},
and suppose the following:
- some open neighbourhood W of q != p has compact Hausdorff closure inside H0;
- p has a neighbourhood base of sets {p} ∪ O, where O runs over a filter base 𝒪 of open subsets of
  H0, and O \ O' is compact and closed in H0 whenever O' ⊆ O are in 𝒪;
- p and q are inseparable.

Then X is not k2H.

*Proof.* Let C be a compact Hausdorff neighbourhood of q, and define d : C -> 2^𝒪 by
d(w)(O) = [w ∈ O]. Let M be the closure of the graph of d in C × 2^𝒪 (compact Hausdorff), let g be
the projection to C ⊆ X, and let Z = {(w,t) ∈ M : t ≡ 1}.
- (q,1) is in Z. Take the net w_{(O,N)} ∈ O ∩ N ∩ C, indexed by O ∈ 𝒪 and N a neighbourhood of q;
  this uses inseparability.
- Z has empty interior in M, because ⋂𝒪 = ∅ by T1.
- Put f = g off Z and f = p on Z. Then f is continuous. For O ∈ 𝒪, the set {(w,t) : t(O) = 1} is a
  neighbourhood of Z. Each of its points outside Z has t(O'') = 0 for some O'' ⊆ O, so w is a limit
  of points of the compact closed set O \ O''. Hence w ∈ O.

So f and g agree on the dense set M \ Z but differ at (q,1). ∎

In particular the "doubling" and "attach a point along a filter of open sets" constructions over
locally compact Hausdorff pieces always fail to be k2H. This explains why the recorded
`omega-one-plus-one-doubled-endpoint` and `double-ultrafilter` are not k2H.

## 3. Why the general case resists

*Proof side.* Let x, y be inseparable, with compact open sets U ∋ x and V ∋ y, y not in U and x not
in V. The construction of 2.3 needs a compact Hausdorff space that parametrises a net converging
to both points. Without a Hausdorff coordinate it can be built in 2^𝔅 (𝔅 = the compact open
sets): take the closure of w ↦ (w ∈ B)_B.

Continuity of a selection f(t) ∈ L(t) = {z : z ∈ B ⇒ t(B) = 1} fails at the *bad* points: points
(w,t) near the target with w outside B, where w is a limit of points of B' \ B''. Such a w is
inseparable from a cluster point c ∈ B' of the same net. So the obstruction only reproduces
another inseparable pair (c,w), and no extremality argument closing this loop was found.

The quasi-separated case also gives nothing. If the compact open sets inside U are closed under
∩ and U is sober, then U is spectral, and a T1 spectral space is Hausdorff. A T1 topology coarser
than a compact Hausdorff H and generated by H-clopen sets is spectral, hence equal to H. So any
counterexample has compact open sets that are not closed under finite intersection, or are not
sober. This rules out all "coarsen a Stone space" constructions.

*Counterexample side.* By G1/2.3, every point of a counterexample that has an inseparable partner
has no compact Hausdorff neighbourhood. Neither does its partner (2.3 needs only one Hausdorff
side, in the attach-a-point form). The k-isolation mechanism of 2.1 needs non-isolated k-isolated
points. In the known examples these come from cocountable-type neighbourhoods, and those destroy
compactness of the basic sets: a countable leftover set becomes closed and discrete. Compactness
needs cofinite-type absorbing points, and those produce convergent sequences into two points, or
violate T1. No construction balancing the two was found.

## 4. Side results

**4.1 Space X1 (compact + k2H + not WH + not T2, T1, not locally compact).** Let Y = ω1 with the
cocountable topology, and X1 = Y ∪ {x}. The open sets are the open subsets of Y, together with the
sets {x} ∪ (Y \ F) for F finite.
- T1: Y is open, and each X1 \ {y} is a neighbourhood of x.
- Compact: x absorbs all but finitely many points.
- Not T2: a cofinite set meets a cocountable one.
- k2H: each y ∈ Y is k-isolated. If g(z) = y, then g^{-1}(Y) contains a compact neighbourhood N
  of z, and g(N) is a compact subset of the cocountable space Y, hence finite, so g is constant
  near z. Lemma 2.1 then applies, x being the only point that is not k-isolated.
- Not WH: map the one-point compactification of an uncountable, co-uncountable D ⊆ Y onto
  {x} ∪ D. The image is not closed.
- Not locally compact at points of Y.

(This is a compact relative of the recorded real line with a cocountable point.)

**4.2 First countable case.** First countable + US => T2, as recorded in B. So every
counterexample to any variant with k2H, WH or US is not first countable, and double-ultrafilter
is not first countable.

**4.3 Core-compact + KC.** This is **open** here. Core-compact does not give compact neighbourhood
bases without sobriety, and T1 spaces need not be sober.

**4.4 (c) Locally path connected + k2H => T2?** **Open**. Nothing beyond F, section G was found. A
path into x gives sequences converging to x; under k2H (so US) these cannot also converge to an
inseparable partner. All attempted constructions either kill every path or break US.

## 5. What remains open

- cob + k2H + not T2 (the central question), and with it all of F's line 1.
- locally-compact / core-compact + k2H + not T2.
- cob / locally-compact + WH + not T2.
- core-compact + KC + not T2.
- lpc + k2H + not T2.

Necessary features of a counterexample to any of these: not first countable; no point with an
inseparable partner has a compact Hausdorff neighbourhood; compact open sets not closed under finite
intersection or not sober; and (for WH) compact open sets that are not compact Hausdorff images.

```json
[
 {"literals": {"compact-open-basis": true, "kc-space": true, "t2": false}, "verdict": "impossible", "statement": "In a KC space with a basis of compact open sets, a compact open neighbourhood of x missing y is closed, so x and y are separated.", "confidence": "high"},
 {"literals": {"locally-compact": true, "kc-space": true, "t2": false}, "verdict": "impossible", "statement": "A KC space in which every point has a neighbourhood base of compact sets is Hausdorff: a compact neighbourhood of x missing y is closed.", "confidence": "high"},
 {"literals": {"compact-open-basis": true, "unique-sequential-limits": true, "t2": false, "locally-compact": true, "core-compact": true, "compact": true, "k2-hausdorff": false, "weak-hausdorff": false}, "verdict": "space", "statement": "double-ultrafilter: beta N with a free ultrafilter doubled.", "confidence": "high"},
 {"literals": {"compact": true, "k2-hausdorff": true, "weak-hausdorff": false, "t1": true, "t2": false, "locally-compact": false}, "verdict": "space", "statement": "Cocountable omega_1 with one point x adjoined whose neighbourhoods are {x} together with cofinite subsets; points of omega_1 are k-isolated, so k2H.", "confidence": "high"},
 {"literals": {"compact-open-basis": true, "k2-hausdorff": true, "t2": false}, "verdict": "open", "statement": "Is every k2-Hausdorff space with a basis of compact open sets Hausdorff? Lemma 2.3 rules out every counterexample in which some inseparable point has a compact Hausdorff neighbourhood.", "confidence": "low"},
 {"literals": {"locally-compact": true, "k2-hausdorff": true, "t2": false}, "verdict": "open", "statement": "Same question for locally compact spaces.", "confidence": "low"},
 {"literals": {"core-compact": true, "k2-hausdorff": true, "t2": false}, "verdict": "open", "statement": "Same question for core-compact spaces.", "confidence": "low"},
 {"literals": {"compact-open-basis": true, "weak-hausdorff": true, "t2": false}, "verdict": "open", "statement": "Weak Hausdorff implies k2H, so a positive k2H answer settles it.", "confidence": "low"},
 {"literals": {"core-compact": true, "kc-space": true, "t2": false}, "verdict": "open", "statement": "Core-compact T1 spaces need not have compact neighbourhood bases.", "confidence": "low"},
 {"literals": {"locally-path-connected": true, "k2-hausdorff": true, "t2": false}, "verdict": "open", "statement": "No proof or counterexample found.", "confidence": "low"}
]
```

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.


This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
