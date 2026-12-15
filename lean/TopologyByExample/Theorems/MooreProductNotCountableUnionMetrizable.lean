/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Develop
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Metrizable.CompletelyMetrizable
public import Mathlib.Topology.Compactness.Lindelof

/-!
# A countable power that is not a countable union of metrizable subspaces

Van Douwen, Lutzer, Pelant and Reed observed that if `X` is a separable first-countable space with
an uncountable discrete subspace `E`, then the countable power `X^ω` is not a countable union of
metrizable subspaces. The argument refines the product topology of `X^ω` to that of the power of
the discrete space `X`, which is completely metrizable and so a Baire space. Some metrizable member
`A` of a countable cover is then dense in a basic open set `B` of the finer topology. Its trace on
the corresponding subspace `Y` of the original power is dense in `Y`, which is separable and first
countable, so it is separable; a separable metrizable space is second countable, but it contains an
uncountable discrete subspace, obtained by moving one free coordinate over `E`.

## Main statements

* `TopologyByExample.Develop.developable_pi_nat`: a countable product of developable spaces is
  developable.
* `TopologyByExample.MooreProduct.sUnion_ne_univ_of_metrizable_pi`: the statement above.

## References

* E. K. van Douwen, D. J. Lutzer, J. Pelant, G. M. Reed, *On unions of metrizable subspaces*,
  Canad. J. Math. 32 (1980), 76–85, Example 2.1.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

universe u

namespace TopologyByExample.Develop

/-- **A countable product of developable spaces is developable.** Make the developments of the
factors decreasing by intersecting the first `n + 1` of them, and let the `n`th open set at `f` be
the set of `g` whose first `n` coordinates lie in the `n`th sets at those of `f`. -/
theorem developable_pi_nat {π : ℕ → Type*} [∀ n, TopologicalSpace (π n)]
    [∀ n, Developable (π n)] : Developable (∀ n, π n) := by
  classical
  choose V hVo hV using fun i ↦ Developable.out (X := π i)
  let V' (i n : ℕ) (x : π i) : Set (π i) := ⋂ k ∈ Finset.range (n + 1), V i k x
  have hV'o : ∀ i n x, IsOpen (V' i n x) := fun i n x ↦
    isOpen_biInter_finset fun k _ ↦ (hVo i k x).1
  have hV'mem : ∀ i n x, x ∈ V' i n x := fun i n x ↦
    mem_iInter₂.2 fun k _ ↦ (hVo i k x).2
  have hV'star : ∀ i x (U : Set (π i)), U ∈ 𝓝 x → ∃ n₀, ∀ n, n₀ ≤ n → ∀ y, x ∈ V' i n y →
      V' i n y ⊆ U := by
    intro i x U hU
    obtain ⟨n₀, hn₀⟩ := hV i x U hU
    refine ⟨n₀, fun n hn y hxy ↦ ?_⟩
    have hk : n₀ ∈ Finset.range (n + 1) := Finset.mem_range.2 (Nat.lt_succ_of_le hn)
    have hxy' : x ∈ V i n₀ y := mem_iInter₂.1 hxy n₀ hk
    exact (biInter_subset_of_mem hk).trans (hn₀ y hxy')
  refine ⟨fun n f ↦ {g | ∀ i ∈ Finset.range n, g i ∈ V' i n (f i)}, fun n f ↦ ⟨?_, ?_⟩, ?_⟩
  · have : {g : ∀ i, π i | ∀ i ∈ Finset.range n, g i ∈ V' i n (f i)} =
        ⋂ i ∈ Finset.range n, (fun g : ∀ i, π i ↦ g i) ⁻¹' V' i n (f i) := by
      ext g; simp
    change IsOpen {g : ∀ i, π i | ∀ i ∈ Finset.range n, g i ∈ V' i n (f i)}
    rw [this]
    exact isOpen_biInter_finset fun i _ ↦ (hV'o i n (f i)).preimage (continuous_apply i)
  · exact fun i _ ↦ hV'mem i n (f i)
  · intro f U hU
    rw [nhds_pi, Filter.mem_pi] at hU
    obtain ⟨I, hI, t, ht, hIt⟩ := hU
    choose n hn using fun i ↦ hV'star i (f i) (t i) (ht i)
    obtain ⟨m, hm⟩ := hI.bddAbove
    refine ⟨max (m + 1) ((Finset.range (m + 1)).sup n), fun y hfy g hg ↦ hIt fun i hi ↦ ?_⟩
    have him : i ∈ Finset.range (max (m + 1) ((Finset.range (m + 1)).sup n)) :=
      Finset.mem_range.2 (lt_max_of_lt_left (Nat.lt_succ_of_le (hm hi)))
    have hnle : n i ≤ max (m + 1) ((Finset.range (m + 1)).sup n) :=
      le_max_of_le_right (Finset.le_sup (f := n)
        (Finset.mem_range.2 (Nat.lt_succ_of_le (hm hi))))
    exact hn i _ hnle (y i) (hfy i him) (hg i him)

end TopologyByExample.Develop

namespace TopologyByExample.MooreProduct

/-- The underlying set of `X` with the discrete topology. -/
def Disc (X : Type u) : Type u := X

instance {X : Type u} : TopologicalSpace (Disc X) := ⊥

/-- The identity from the discrete copy. -/
def Disc.toX {X : Type u} (d : Disc X) : X := d

/-- The identity into the discrete copy. -/
def Disc.ofX {X : Type u} (x : X) : Disc X := x

instance {X : Type u} : DiscreteTopology (Disc X) := ⟨rfl⟩

variable {X : Type u} [TopologicalSpace X]

/-- A subset `S` with a countable subset `D` that is dense in `S` is a separable subspace. -/
theorem separableSpace_of_subset_closure {S D : Set X} (hDS : D ⊆ S) (hDc : D.Countable)
    (hSD : S ⊆ closure D) : SeparableSpace S := by
  refine ⟨⟨Subtype.val ⁻¹' D, hDc.preimage Subtype.val_injective, fun x ↦ ?_⟩⟩
  rw [Topology.IsInducing.subtypeVal.closure_eq_preimage_closure_image, mem_preimage,
    Subtype.image_preimage_coe S D, inter_eq_right.2 hDS]
  exact hSD x.property

/-- **A countable power of a separable first-countable space with an uncountable discrete
subspace is not a countable union of metrizable subspaces** (van Douwen–Lutzer–Pelant–Reed,
Example 2.1). -/
theorem sUnion_ne_univ_of_metrizable_pi [SeparableSpace X] [FirstCountableTopology X]
    {E : Set X} (hE : IsDiscrete E) (hEc : ¬ E.Countable) {ℱ : Set (Set (ℕ → X))}
    (hℱ : ℱ.Countable) (hmet : ∀ A ∈ ℱ, MetrizableSpace A) : ⋃₀ ℱ ≠ univ := by
  classical
  intro hcov
  obtain ⟨e0, he0⟩ : E.Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty] at h
    exact hEc (h ▸ countable_empty)
  -- the power of the discrete space, and the identity onto the original power
  let ι : (ℕ → Disc X) → (ℕ → X) := fun z n ↦ (z n).toX
  have hd : Continuous (Disc.toX : Disc X → X) := continuous_of_discreteTopology
  have hι : Continuous ι := continuous_pi fun n ↦ hd.comp (continuous_apply n)
  have : Nonempty (ℕ → Disc X) := ⟨fun _ ↦ Disc.ofX e0⟩
  have : Countable ℱ := hℱ.to_subtype
  have hunion : ⋃ A : ℱ, closure (ι ⁻¹' A.val) = univ := by
    refine eq_univ_of_forall fun z ↦ ?_
    obtain ⟨A, hA, hzA⟩ := mem_sUnion.1 (hcov ▸ mem_univ (ι z))
    exact mem_iUnion.2 ⟨⟨A, hA⟩, subset_closure hzA⟩
  obtain ⟨⟨A, hA⟩, z0, hz0⟩ := nonempty_interior_of_iUnion_of_closed
    (fun _ ↦ isClosed_closure) hunion
  -- a cylinder `B` of the finer topology inside the closure of `ι ⁻¹' A`
  have hz0n : interior (closure (ι ⁻¹' A)) ∈ 𝓝 z0 := isOpen_interior.mem_nhds hz0
  rw [nhds_pi, Filter.mem_pi] at hz0n
  obtain ⟨I, hI, t, ht, hIt⟩ := hz0n
  let B : Set (ℕ → Disc X) := I.pi fun i ↦ {z0 i}
  have hBo : IsOpen B := isOpen_set_pi hI fun i _ ↦ isOpen_discrete _
  have hBcl : B ⊆ closure (ι ⁻¹' A) := fun z hz ↦ interior_subset (hIt fun i hi ↦ by
    have hzi : z i = z0 i := hz i hi
    have : z0 i ∈ t i := mem_of_mem_nhds (ht i)
    rwa [hzi])
  let Y : Set (ℕ → X) := I.pi fun i ↦ {(z0 i).toX}
  have hBY : ∀ z, z ∈ B → ι z ∈ Y := fun z hz i hi ↦ by
    have := hz i hi
    simp only [mem_singleton_iff] at this ⊢
    exact congrArg (Disc.toX : Disc X → X) this
  have hYB : ∀ g : ℕ → X, g ∈ Y → (fun n ↦ Disc.ofX (g n)) ∈ B := fun g hg i hi ↦ by
    have := hg i hi
    simp only [mem_singleton_iff] at this ⊢
    exact this
  -- a coordinate outside `I`
  obtain ⟨b, hb⟩ := hI.bddAbove
  have hk : b + 1 ∉ I := fun h ↦ by have := hb h; omega
  set k := b + 1 with hkdef
  let S : Set (ℕ → X) := A ∩ Y
  -- (F1) the trace of `A` on `Y` is dense in `Y`
  have hF1 : ∀ O : Set (ℕ → X), IsOpen O → (O ∩ Y).Nonempty → (O ∩ S).Nonempty := by
    rintro O hO ⟨g, hgO, hgY⟩
    obtain ⟨z', ⟨hz'O, hz'B⟩, hz'A⟩ := mem_closure_iff.1
      (hBcl (hYB g hgY)) (ι ⁻¹' O ∩ B) ((hO.preimage hι).inter hBo)
      ⟨hgO, hYB g hgY⟩
    exact ⟨ι z', hz'O, hz'A, hBY z' hz'B⟩
  -- (F2) a point of `S` with prescribed `k`th coordinate
  have hF2 : ∀ a : X, ∃ f ∈ S, f k = a := fun a ↦ by
    let zg : ℕ → Disc X := Function.update z0 k (Disc.ofX a)
    have hzgB : zg ∈ B := fun i hi ↦ by
      have : i ≠ k := fun h ↦ hk (h ▸ hi)
      simp only [zg, mem_singleton_iff]
      exact Function.update_of_ne this _ _
    obtain ⟨z', ⟨hz'B, hz'k⟩, hz'A⟩ := mem_closure_iff.1 (hBcl hzgB)
      (B ∩ (fun z : ℕ → Disc X ↦ z k) ⁻¹' {Disc.ofX a})
      (hBo.inter ((isOpen_discrete _).preimage (continuous_apply k)))
      ⟨hzgB, by
        change Function.update z0 k (Disc.ofX a) k ∈ ({Disc.ofX a} : Set (Disc X))
        rw [Function.update_self]
        exact mem_singleton _⟩
    exact ⟨ι z', ⟨hz'A, hBY z' hz'B⟩, hz'k⟩
  choose φ hφS hφk using hF2
  -- the trace is separable
  let r : (ℕ → X) → (ℕ → X) := fun g i ↦ if i ∈ I then (z0 i).toX else g i
  have hr : Continuous r := continuous_pi fun i ↦ by
    by_cases hi : i ∈ I
    · simp only [r, hi, ↓reduceIte]; exact continuous_const
    · simp only [r, hi, ↓reduceIte]; exact continuous_apply i
  have hrY : ∀ g, r g ∈ Y := fun g i hi ↦ by simp [r, hi]
  have hYr : ∀ g ∈ Y, r g = g := fun g hg ↦ funext fun i ↦ by
    by_cases hi : i ∈ I
    · have := hg i hi
      simp only [mem_singleton_iff] at this
      simp only [r, hi, ↓reduceIte]
      exact this.symm
    · simp [r, hi]
  obtain ⟨D0, hD0c, hD0d⟩ := exists_countable_dense (ℕ → X)
  let Q : Set (ℕ → X) := r '' D0
  have hQc : Q.Countable := hD0c.image _
  have hQY : Q ⊆ Y := by rintro _ ⟨q, -, rfl⟩; exact hrY q
  have hYQ : Y ⊆ closure Q := fun g hg ↦ by
    have h1 : r g ∈ r '' closure D0 := ⟨g, by rw [hD0d.closure_eq]; trivial, rfl⟩
    rw [hYr g hg] at h1
    exact image_closure_subset_closure_image hr h1
  have hQd : ∀ O : Set (ℕ → X), IsOpen O → (O ∩ Y).Nonempty → (O ∩ Q).Nonempty := by
    rintro O hO ⟨g, hgO, hgY⟩
    obtain ⟨q, hqO, hqQ⟩ := mem_closure_iff.1 (hYQ hgY) O hO hgO
    exact ⟨q, hqO, hqQ⟩
  choose Bs hBs using fun q : ℕ → X ↦ (𝓝 q).exists_antitone_basis
  have hex : ∀ q : ℕ → X, q ∈ Q → ∀ n : ℕ, ∃ s ∈ S, s ∈ interior (Bs q n) := by
    intro q hq n
    obtain ⟨s, hsO, hsS⟩ := hF1 (interior (Bs q n)) isOpen_interior
      ⟨q, mem_interior_iff_mem_nhds.2 ((hBs q).mem n), hQY hq⟩
    exact ⟨s, hsS, hsO⟩
  choose! sf hsfS hsfO using hex
  let Dset : Set (ℕ → X) := (fun p : (ℕ → X) × ℕ ↦ sf p.1 p.2) '' (Q ×ˢ univ)
  have hDc : Dset.Countable := (hQc.prod countable_univ).image _
  have hDS : Dset ⊆ S := by
    rintro _ ⟨⟨q, n⟩, ⟨hq, -⟩, rfl⟩
    exact hsfS q hq n
  have hSD : S ⊆ closure Dset := fun m hm ↦ by
    refine mem_closure_iff.2 fun O hO hmO ↦ ?_
    obtain ⟨q, hqO, hqQ⟩ := hQd O hO ⟨m, hmO, hm.2⟩
    obtain ⟨n, hn⟩ := (hBs q).mem_iff.1 (hO.mem_nhds hqO)
    exact ⟨sf q n, hn (interior_subset (hsfO q hqQ n)), ⟨(q, n), ⟨hqQ, mem_univ _⟩, rfl⟩⟩
  -- `S` is metrizable and separable, hence second countable
  have hSA : S ⊆ A := inter_subset_left
  have : MetrizableSpace S := by
    have := hmet A hA
    exact (Topology.IsEmbedding.inclusion hSA).metrizableSpace
  have : SeparableSpace S := separableSpace_of_subset_closure hDS hDc hSD
  have : SecondCountableTopology S := by
    let := TopologicalSpace.metrizableSpaceMetric S
    exact UniformSpace.secondCountable_of_separable S
  -- the uncountable discrete subspace
  let F' : Set S := {s | ∃ a ∈ E, s.val = φ a}
  have hF'd : IsDiscrete F' := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.2 fun s hs ↦ ?_
    obtain ⟨a, haE, hsa⟩ := hs
    obtain ⟨u, hu, hua⟩ := isDiscrete_iff_forall_mem_exists_isOpen.1 hE a haE
    refine ⟨{s' : S | s'.val k ∈ u}, hu.preimage ((continuous_apply k).comp continuous_subtypeVal),
      ?_⟩
    ext s'
    constructor
    · rintro ⟨hs'u, a', ha'E, hs'a'⟩
      have : a' ∈ u ∩ E := ⟨by simpa [hs'a', hφk a'] using hs'u, ha'E⟩
      rw [hua] at this
      rw [mem_singleton_iff] at this ⊢
      exact Subtype.ext (hs'a'.trans (this ▸ hsa.symm))
    · rintro rfl
      refine ⟨?_, a, haE, hsa⟩
      have : a ∈ u ∩ E := hua ▸ mem_singleton a
      simpa [hsa, hφk a] using this.1
  have hF'c : F'.Countable := (HereditarilyLindelofSpace.isLindelof F').countable_of_isDiscrete hF'd
  refine hEc (Set.Countable.mono ?_ (hF'c.image fun s : S ↦ s.val k))
  exact fun a ha ↦ ⟨⟨φ a, hφS a⟩, ⟨a, ha, rfl⟩, hφk a⟩

end TopologyByExample.MooreProduct
