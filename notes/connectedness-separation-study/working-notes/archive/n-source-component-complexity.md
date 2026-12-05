# Ordinary component incidence can be Π¹₂-complete

Historical research record, preserved on 5 December 2026. Intermediate
claims and later corrections are retained; consult the [research account](../research-account.md)
for their current status. This archive is outside the published site.

Status: targeted primary-source check and mathematical deduction, 5 December
2026. No Lean claim. This concerns general Polish spaces, not the special
biconnected countable-deletion families in the conjecture.

Independent check: P3 read §§1–3 against the author PDF and accepted the
fixed-space reduction, its continuous marked-pair map, and both scope
checks without correction.

## 1. Checked primary source

Gabriel Debs and Jean Saint Raymond, *The descriptive complexity of
connectedness in Polish spaces*, Fundamenta Mathematicae **249** (2020),
no. 3, 261–286.

* [Author PDF](https://webusers.imj-prg.fr/~jean.saint-raymond/preprints/Connect.pdf).
* [Author's publication record](https://webusers.imj-prg.fr/~jean.saint-raymond/publiste.html).

In the author's PDF, Proposition 4.1 and Theorem 4.2 (p. 7) say that the
connected closed subsets of a Polish space form a Π¹₂ set in its Effros
Borel space, and this bound is attained for a Polish subspace of the cube.
Lemma 3.6 (p. 6) supplies the complete parameter set. Lemmas 4.5–4.6
(pp. 8–9) give a stronger marked-pair reduction: two fixed points belong
to every constructed fiber; in the positive case the whole fiber is
connected, and in the negative case a clopen partition separates those
points. These are ordinary connectedness statements, not path or
continuum connectedness.

The following fixed-total-space consequence is a deduction from that
explicit construction, rather than a separately stated source theorem.

## 2. A fixed Polish total space

Let I=[0,1]. Choose a Cantor set Δ with
{1/4,3/4}⊂Δ⊂[1/4,3/4], a countable dense Q⊂Δ, and put P=Δ\Q.
The parameter space B=K*(Δ²), with its ordinary compact hyperspace
topology, is compact and zero-dimensional. Put

    P₂ = {K∈B : for every a∈Δ, K(a)∩P is nonempty}.

The source's Lemma 3.6 makes P₂ Π¹₂-complete. Define

    X = {(x,y,z)∈I³ : x∉Δ or (y∈P and z=0)},
    Ψ(K) = {(x,y,z)∈I³ :
              z+dist(x,Δ) ≥ ½ dist₁((x,y,z), K×{0})},
    Φ(K) = X∩Ψ(K).

Here X is Gδ, and each Ψ(K) is closed. More importantly, membership in
Ψ is jointly closed: distance to K×{0} is continuous jointly in the
point and the nonempty compact set K, for the Hausdorff metric. Hence

    Z = {(K,u)∈B×I³ : u∈Φ(K)}

is Gδ in the compact metric product B×I³, so Z is Polish. No choice of
a topology on the Effros space of closed subsets of X is needed for
this assertion.

Projection Z→B is continuous. Since B is zero-dimensional, every
connected subset of Z is contained in a single parameter fiber.
That fiber is homeomorphic to Φ(K). Consequently, component membership
inside one fiber agrees with component membership in Z.

Set v₀=(0,0,1) and v₁=(1,0,1). Both belong to every Φ(K). If K∉P₂,
choose a∈Δ with K(a)⊂Q. The entire x=a section of Φ(K) is absent,
so x<a and x>a separate v₀ from v₁. If K∈P₂, Lemma 4.6 makes Φ(K)
connected. Thus the continuous map

    K ↦ ((K,v₀),(K,v₁)) ∈ Z²

reduces P₂ to ordinary same-component incidence on the fixed Polish Z.
Together with the Π¹₂ upper bound proved by the countable transfinite
certificates in §18 of the impossibility note, this proves that the
ordinary component relation of a fixed Polish space can be Π¹₂-complete.
In particular there is no general analytic, coanalytic, or Σ¹₂ bound
for that relation. The corresponding uniform relation for these closed
Polish fibers is already Π¹₂-complete.

## 3. Why this does not settle our restoration family

Every Φ(K) contains both disjoint arcs

    {0}×I×{1},       {1}×I×{1}.

Indeed, for either x=0 or x=1, every y∈I, and any (a,b)∈K,
dist₁((x,y,1),(a,b,0))≤3/4+3/4+1=5/2, while
1+dist(x,Δ)=5/4. Thus none of these fibers is biconnected or
punctiform, and all of them are non-totally-disconnected regardless of K.

Nor are the displayed fibers obtained by deleting subsets of one fixed
countable set. For example, let K₀={(1/4,1/4)} and
K₁={(1/4,3/4)}. The whole segment

    {(0,1/4,z) : 0≤z<1/4}

lies in Φ(K₀)\Φ(K₁). Its points satisfy the first inequality for
every z≥0, whereas the second requires z≥1/4. The symmetric
difference is therefore uncountable. This rules out representing this
literal family as a common ambient set minus variable subsets of one
countable set. It does not exclude a different coding with special
features.

Thus a regularity improvement for our restorations must use their
biconnectedness, their countable dispersion core, their particular
countable-deletion form, or some combination. General Polishness and
uniform Gδ membership alone are insufficient.

## 4. Totally disconnected closed subspaces: remaining uncertainty

The checked paper does not settle the complexity of the totally
disconnected members of F(X), and the bounded additional search did not
locate a primary theorem giving that exact complexity. Do not transfer
the paper's statements about zero-dimensional closed sets to total
disconnectedness: those properties differ for noncompact Polish spaces.

A safe direct bound for TD(X)⊂F(X) is Π¹₃: non-total-disconnectedness
is witnessed by a nondegenerate closed connected subset, and connectedness
of the witness is Π¹₂. This is only an upper bound, not a claim of
optimality or of a known completeness theorem. The fixed-pair hardness
above does not itself prove hardness for TD(X), since its fibers all
contain the displayed arcs.

## 5. A similarly titled paper does not answer this question

Hevessy, Uyar and Vejnar, *The Complexity of Connectedness Relations on
Polish Spaces*, [arXiv:2601.00601](https://arxiv.org/abs/2601.00601),
studies arc, continuum, and finite-chain-of-small-continua relations.
Its analytic-incidence conclusions do not concern the ordinary connected
component relation used here. It cannot supply the proposed analytic
bound for countable-core restorations.

This note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
