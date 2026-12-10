/-
Copyright (c) 2026 Lucas Wiman, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.MooreLSpace.Space
public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
public import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# A regular nonseparable space whose square has countable spread

Given the two-column coloring of Theorem 14 of Assaf Shani's *On Moore's partition*,
put on the countable ordinals the topology induced by their binary color profiles.
The diagonal coordinate distinguishes each point from all its predecessors. In the
square, an uncountable discrete family would give finite coordinate neighborhoods
separating all its members. Thin their supports to a Δ-system, fix their values on
the root and their patterns on the petals, and use the coloring on the two remaining
moving coordinates. Two distinct members must then agree on one member's neighborhood.

The induced-topology and Δ-system arguments adapt Lucas Wiman's formalization in
`TopologyByExample.Spaces.MooreLSpace.Space`. The binary diagonal, two-coordinate
matching argument, and specialization to the catalogue statement are added here.

This file was adapted by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open scoped Ordinal
open Set Topology TopologicalSpace Order Cardinal
open TopologyByExample.CompactHausdorff
open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.OpenProblems.Solutions.ShaniSquare

/-- Points of Shani's coloring space. The unit diagonal marks the first ordinal not hidden
from a coordinate test. Strictly above the diagonal we use the two-color partition. -/
@[ext]
structure Point (_ : Ω → Ω → Bool) where
  /-- The countable ordinal of this point. -/
  index : Ω

variable (c : Ω → Ω → Bool)

/-- The binary profile of a countable ordinal. -/
noncomputable def embed (x : Point c) (α : Ω) : Bool :=
  if α < x.index then c α x.index else decide (α = x.index)

noncomputable instance : TopologicalSpace (Point c) :=
  TopologicalSpace.induced (embed c) inferInstance

/-- The topology on the coloring space is induced by the profile map. -/
theorem inducing : Topology.IsInducing (embed c) := ⟨rfl⟩

/-- Evaluation at the larger of two distinct ordinals separates their profiles. -/
theorem embed_injective : Function.Injective (embed c) := by
  rintro ⟨x⟩ ⟨y⟩ h
  congr 1
  rcases lt_trichotomy x y with hlt | heq | hgt
  · have z := congrFun h y
    simp [embed, not_lt_of_ge hlt.le, ne_of_gt hlt] at z
  · exact heq
  · have z := congrFun h x
    simp [embed, not_lt_of_ge hgt.le, ne_of_gt hgt] at z

instance : T1Space (Point c) :=
  (show Topology.IsEmbedding (embed c) from ⟨inducing c, embed_injective c⟩).t1Space

instance : RegularSpace (Point c) := (inducing c).regularSpace

/-- Every countable set misses a nonempty coordinate cylinder. -/
theorem not_separable : ¬ SeparableSpace (Point c) := by
  apply not_separableSpace_of_surjective (x := Point.mk) (fun y ↦ ⟨y.index, rfl⟩)
  intro α hd
  let γ := succ α
  have hO : IsOpen {x : Point c | embed c x γ = true} :=
    (isOpen_discrete ({true} : Set Bool)).preimage
      ((continuous_apply γ).comp (inducing c).continuous)
  obtain ⟨_, hy, ⟨β, hβ, rfl⟩⟩ := hd.inter_open_nonempty _ hO ⟨⟨γ⟩, by simp [embed]⟩
  have hh : β < γ := (mem_Iic.mp hβ).trans_lt (lt_succ α)
  simp [embed, not_lt_of_ge hh.le, ne_of_gt hh] at hy

/-- A finite set of coordinate values determines a neighborhood inside any given open set. -/
theorem cylinder {x : Point c} {U : Set (Point c)} (ho : IsOpen U) (hx : x ∈ U) :
    ∃ F : Finset Ω, ∀ y : Point c, (∀ i ∈ F, embed c y i = embed c x i) → y ∈ U := by
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨F, u, hu, hsub⟩ := isOpen_pi_iff.mp hV _ hx
  exact ⟨F, fun y h ↦ hsub fun i hi ↦ (h i hi).symm ▸ (hu i hi).2⟩

/-- A neighborhood of a pair can be tested on one finite set in both coordinates. -/
theorem square_cylinder {x : Point c × Point c} {U : Set (Point c × Point c)}
    (ho : IsOpen U) (hx : x ∈ U) :
    ∃ F : Finset Ω, ∀ y : Point c × Point c,
      (∀ i ∈ F, embed c y.1 i = embed c x.1 i ∧ embed c y.2 i = embed c x.2 i) → y ∈ U := by
  obtain ⟨A, B, hA, hB, hxA, hxB, hsub⟩ := isOpen_prod_iff.mp ho x.1 x.2 hx
  obtain ⟨F, hF⟩ := cylinder c hA hxA
  obtain ⟨G, hG⟩ := cylinder c hB hxB
  exact ⟨F ∪ G, fun y h ↦ hsub ⟨hF _ fun i hi ↦ (h i (Finset.mem_union_left _ hi)).1,
    hG _ fun i hi ↦ (h i (Finset.mem_union_right _ hi)).2⟩⟩

/-- A two-column finite-pattern coloring in the sense of Shani's Theorem 14. -/
def Rectangles : Prop :=
  ∀ (k l : ℕ), l ≤ 2 →
    ∀ (A : Set (Fin k → Ω)) (B : Set (Fin l → Ω)),
    (∀ γ, ∃ a ∈ A, ∀ i, γ < a i) → (∀ γ, ∃ b ∈ B, ∀ j, γ < b j) →
    (∀ a ∈ A, Function.Injective a) → (∀ b ∈ B, Function.Injective b) →
    ∀ φ : Fin k → Fin l → Bool, ∃ a ∈ A, ∃ b ∈ B,
      (∀ i j, a i < b j) ∧ ∀ i j, c (a i) (b j) = φ i j

/-- Disjoint finite tuples indexed by unboundedly many countable ordinals are cofinal. -/
theorem cofinal_petals {k : ℕ} (a : Ω → Fin k → Ω) {S : Set Ω} (hS : ¬BddAbove S)
    (hdis : ∀ ξ ∈ S, ∀ η ∈ S, ∀ i j, a ξ i = a η j → ξ = η) :
    ∀ γ, ∃ ξ ∈ S, ∀ i, γ < a ξ i := by
  intro γ
  have hsmall : (S ∩ {ξ | ∃ i, a ξ i ≤ γ}).Countable := by
    refine ((OmegaOne.countable_Iic γ).biUnion fun y _ ↦
      (show {ξ | ξ ∈ S ∧ ∃ i, a ξ i = y}.Subsingleton from ?_).countable).mono ?_
    · rintro ξ ⟨hξ, i, hi⟩ η ⟨hη, j, hj⟩
      exact hdis _ hξ _ hη _ _ (hi.trans hj.symm)
    · rintro ξ ⟨hξ, i, hi⟩
      exact mem_biUnion (x := a ξ i) hi ⟨hξ, i, rfl⟩
  obtain ⟨ξ, hξ, hgood⟩ := nonempty_of_not_bddAbove (not_bddAbove_diff hS hsmall)
  exact ⟨ξ, hξ, fun i ↦ lt_of_not_ge fun h ↦ hgood ⟨hξ, i, h⟩⟩

/-- A rectangle pattern matches petals from two distinct members of an unbounded family. -/
theorem match_petals (hc : Rectangles c) {k : ℕ} (a : Ω → Fin k → Ω) {S : Set Ω}
    (hS : ¬BddAbove S) (hinj : ∀ ξ ∈ S, Function.Injective (a ξ))
    (hdis : ∀ ξ ∈ S, ∀ η ∈ S, ∀ i j, a ξ i = a η j → ξ = η)
    (J : Finset (Fin k)) (hJ : J.card ≤ 2) (φ : Fin k → Fin k → Bool) :
    ∃ ξ ∈ S, ∃ η ∈ S, ξ ≠ η ∧
      ∀ i j, j ∈ J → a ξ i < a η j ∧ c (a ξ i) (a η j) = φ i j := by
  classical
  obtain ⟨S₁, hs₁, S₂, hs₂, hd, hb₁, hb₂⟩ := exists_split hS
  let e := J.orderEmbOfFin rfl
  let b : Ω → Fin J.card → Ω := fun ξ j ↦ a ξ (e j)
  have h₁ := cofinal_petals a hb₁ (fun ξ hξ η hη ↦ hdis ξ (hs₁ hξ) η (hs₁ hη))
  have h₂ := cofinal_petals a hb₂ (fun ξ hξ η hη ↦ hdis ξ (hs₂ hξ) η (hs₂ hη))
  obtain ⟨_, ⟨ξ, hξ, rfl⟩, _, ⟨η, hη, rfl⟩, hlt, hcolor⟩ :=
    hc k J.card hJ (a '' S₁) (b '' S₂)
      (fun γ ↦ by obtain ⟨ξ,hξ,h⟩ := h₁ γ; exact ⟨_,⟨ξ,hξ,rfl⟩,h⟩)
      (fun γ ↦ by obtain ⟨η,hη,h⟩ := h₂ γ; exact ⟨_,⟨η,hη,rfl⟩,fun j ↦ h (e j)⟩)
      (by rintro _ ⟨ξ,hξ,rfl⟩; exact hinj ξ (hs₁ hξ))
      (by rintro _ ⟨η,hη,rfl⟩; exact (hinj η (hs₂ hη)).comp e.injective)
      (fun i j ↦ φ i (e j))
  refine ⟨ξ, hs₁ hξ, η, hs₂ hη, fun h ↦ (Set.disjoint_left.mp hd hξ (h ▸ hη)), ?_⟩
  intro i j hj
  have hmem : j ∈ Set.range e := by
    rw [show Set.range e = (J : Set (Fin k)) from Finset.range_orderEmbOfFin _ _]
    exact hj
  obtain ⟨j, rfl⟩ := hmem
  exact ⟨hlt i j, hcolor i j⟩

private noncomputable def coord {k : ℕ} {R : Finset Ω} (a : Fin k → Ω) : Option (R ⊕ Fin k) → Ω
  | none => ⊥
  | some (.inl r) => r
  | some (.inr i) => a i

/-- An uncountable family of distinct pairs cannot be separated by finite coordinate tests. -/
theorem collide (hc : Rectangles c) (x : Ω → Bool → Ω) (hx : Function.Injective x)
    (F : Ω → Finset Ω) :
    ∃ ξ η, ξ ≠ η ∧ ∀ r ∈ F ξ, ∀ j,
      embed c ⟨x η j⟩ r = embed c ⟨x ξ j⟩ r := by
  classical
  let G (ξ : Ω) := insert (x ξ true) (insert (x ξ false) (F ξ))
  have hxG (ξ : Ω) (j : Bool) : x ξ j ∈ G ξ := by cases j <;> simp [G]
  have hGunc : ¬(G '' univ).Countable := by
    intro hh
    let U : Set Ω := ⋃ t ∈ G '' univ, (t : Set Ω)
    have hU : U.Countable := hh.biUnion fun t _ ↦ t.finite_toSet.countable
    let f (ξ : Ω) (j : Bool) : U := ⟨x ξ j, mem_biUnion ⟨ξ, mem_univ _, rfl⟩ (hxG ξ j)⟩
    have : Countable U := hU.to_subtype
    have hf : Function.Injective f := fun i j h ↦
      hx (funext fun b ↦ congrArg Subtype.val (congrFun h b))
    exact not_countable (α := Ω) hf.countable
  obtain ⟨S₀, -, hb₀, hi₀⟩ := exists_injOn_not_bddAbove G hGunc
  obtain ⟨S₁, -, hb₁, R, hR⟩ := exists_indexed_deltaSystem hb₀ G hi₀
  let P ξ := G ξ \ R
  obtain ⟨k, hb₂⟩ := exists_not_bddAbove_fiber hb₁ fun ξ ↦ (P ξ).card
  let S₂ := S₁ ∩ (fun ξ ↦ (P ξ).card) ⁻¹' {k}
  let a (ξ : Ω) (i : Fin k) := if h : (P ξ).card = k then (P ξ).orderEmbOfFin h i else ⊥
  have ha (ξ : Ω) (hξ : ξ ∈ S₂) :
      Function.Injective (a ξ) ∧ ∀ r, r ∈ P ξ ↔ ∃ i, a ξ i = r := by
    have h : (P ξ).card = k := hξ.2
    have he : a ξ = (P ξ).orderEmbOfFin h := funext fun i ↦ dite_eq_left h
    rw [he]
    exact ⟨((P ξ).orderEmbOfFin h).injective, fun r ↦ by
      rw [← Finset.mem_coe, ← Finset.range_orderEmbOfFin _ h]; rfl⟩
  have hdis : ∀ ξ ∈ S₂, ∀ η ∈ S₂, ∀ i j, a ξ i = a η j → ξ = η := by
    intro ξ hξ η hη i j he
    by_contra hn
    have h₁ := (ha ξ hξ).2 _ |>.mpr ⟨i, rfl⟩
    have h₂ := (ha η hη).2 _ |>.mpr ⟨j, he.symm⟩
    have hmem := Finset.mem_inter.mpr ⟨(Finset.mem_sdiff.mp h₁).1, (Finset.mem_sdiff.mp h₂).1⟩
    rw [hR ξ hξ.1 η hη.1 hn] at hmem
    exact (Finset.mem_sdiff.mp h₁).2 hmem
  have htags : ∀ ξ, ∃ t : Bool → Option (R ⊕ Fin k),
      ξ ∈ S₂ → ∀ j, coord (a ξ) (t j) = x ξ j := by
    intro ξ
    by_cases hs : ξ ∈ S₂
    · have ht (j : Bool) : ∃ t : Option (R ⊕ Fin k), coord (a ξ) t = x ξ j := by
        by_cases hr : x ξ j ∈ R
        · exact ⟨some (.inl ⟨_, hr⟩), rfl⟩
        · obtain ⟨i, hi⟩ := (ha ξ hs).2 _ |>.mp (Finset.mem_sdiff.mpr ⟨hxG ξ j, hr⟩)
          exact ⟨some (.inr i), hi⟩
      choose t ht' using ht
      exact ⟨t, fun _ ↦ ht'⟩
    · exact ⟨fun _ ↦ none, fun h ↦ False.elim (hs h)⟩
  choose tag htag using htags
  obtain ⟨t, hb₃⟩ := exists_not_bddAbove_fiber hb₂ tag
  let S₃ := S₂ ∩ tag ⁻¹' {t}
  let root (ξ : Ω) (r : R) (j : Bool) := embed c ⟨x ξ j⟩ r
  let petal (ξ : Ω) (i : Fin k) (j : Bool) := embed c ⟨x ξ j⟩ (a ξ i)
  obtain ⟨ur, hb₄⟩ := exists_not_bddAbove_fiber hb₃ root
  let S₄ := S₃ ∩ root ⁻¹' {ur}
  obtain ⟨v, hb₅⟩ := exists_not_bddAbove_fiber hb₄ petal
  let S₅ := S₄ ∩ petal ⁻¹' {v}
  have hd (ξ : Ω) (hs : ξ ∈ S₅) (j : Bool) : coord (a ξ) (t j) = x ξ j := by
    have h : tag ξ = t := hs.1.1.2
    rw [← h]; exact htag ξ hs.1.1.1 j
  have hV (ξ : Ω) (hs : ξ ∈ S₅) (i : Fin k) (j : Bool) :
      v i j = embed c ⟨x ξ j⟩ (a ξ i) := congrFun (congrFun (show petal ξ = v from hs.2).symm i) j
  let q : Option (R ⊕ Fin k) → Finset (Fin k)
    | some (.inr j) => {j}
    | _ => ∅
  have hq (s : Option (R ⊕ Fin k)) : (q s).card ≤ 1 := by
    rcases s with _ | (r|i) <;> simp [q]
  let J := q (t true) ∪ q (t false)
  have hJ : J.card ≤ 2 := (Finset.card_union_le _ _).trans (add_le_add (hq _) (hq _))
  let φ (i j : Fin k) := if t true = some (.inr j) then v i true else v i false
  have hvcong (i : Fin k) {j j' : Bool} (ht : t j = t j') : v i j = v i j' := by
    obtain ⟨ζ,hζ⟩ := nonempty_of_not_bddAbove hb₅
    have hsame : x ζ j = x ζ j' := by rw [← hd ζ hζ j, ← hd ζ hζ j', ht]
    rw [hV ζ hζ i j, hV ζ hζ i j', hsame]
  have hφ (i m : Fin k) (j : Bool) (hm : t j = some (.inr m)) : φ i m = v i j := by
    cases j with
    | true => simp [φ, hm]
    | false =>
      by_cases ht : t true = some (.inr m)
      · simpa [φ, ht] using hvcong i (ht.trans hm.symm)
      · simp [φ, ht]
  obtain ⟨ξ,hξ,η,hη,hne,hc'⟩ := match_petals c hc a hb₅
    (fun i hi ↦ (ha i hi.1.1.1).1)
    (fun i hi j hj ↦ hdis i hi.1.1.1 j hj.1.1.1) J hJ φ
  refine ⟨ξ, η, hne, ?_⟩
  intro r hr j
  by_cases hrR : r ∈ R
  · exact congrFun (congrFun ((show root η = ur from hη.1.2).trans
      (show root ξ = ur from hξ.1.2).symm) ⟨r,hrR⟩) j
  have hG : r ∈ G ξ := Finset.mem_insert_of_mem (Finset.mem_insert_of_mem hr)
  obtain ⟨i,rfl⟩ := (ha ξ hξ.1.1.1).2 _ |>.mp (Finset.mem_sdiff.mpr ⟨hG,hrR⟩)
  rcases ht : t j with _ | (u|m)
  · have he : x η j = x ξ j := by rw [← hd η hη j, ← hd ξ hξ j, ht]; rfl
    rw [he]
  · have he : x η j = x ξ j := by rw [← hd η hη j, ← hd ξ hξ j, ht]; rfl
    rw [he]
  · have hm : m ∈ J := by cases j <;> simp [J,q,ht]
    obtain ⟨hlt, hcol⟩ := hc' i m hm
    have hxb : x η j = a η m := by rw [← hd η hη j, ht]; rfl
    rw [← hV ξ hξ i j, hxb]
    simpa [embed, hlt] using hcol.trans (hφ i m j ht)

/-- A countable-spread square for this nonseparable regular space refutes Conjecture (M). -/
theorem refutes_catalogue (hs : topSpread (Point c × Point c) ≤ ℵ₀) :
    ¬ CardinalInvariantsAndPartitions.TodorcevicConjectureMSquareCountableSpread := by
  intro h
  have := (h (Point c) inferInstance inferInstance hs).1
  exact not_separable c (hereditarilySeparable_separable (X := Point c))

/-- Every discrete subspace of the square of the coloring space is countable. -/
theorem spread_square (hc : Rectangles c) : topSpread (Point c × Point c) ≤ ℵ₀ := by
  classical
  apply csSup_le'
  rintro _ ⟨D, hD, rfl⟩
  by_contra! hu
  have hmk : #Ω = ℵ₁ := by
    change #((ω₁ : Ordinal.{0}).ToType) = ℵ₁
    rw [Cardinal.mk_toType, Ordinal.card_omega]
  have hle : #Ω ≤ #D := hmk ▸ Cardinal.aleph_one_le_iff.mpr hu
  obtain ⟨e⟩ : Nonempty (Ω ↪ D) := hle
  let d (ξ : Ω) : Point c × Point c := (e ξ).val
  let x (ξ : Ω) (j : Bool) : Ω := if j then (d ξ).1.index else (d ξ).2.index
  have hinj : Function.Injective x := by
    intro ξ η h
    apply e.injective
    apply Subtype.ext
    apply Prod.ext
    · exact Point.ext (by simpa [x] using congrFun h true)
    · exact Point.ext (by simpa [x] using congrFun h false)
  have hs (ξ : Ω) : ∃ F : Finset Ω, ∀ η, (∀ r ∈ F, ∀ j,
      embed c ⟨x η j⟩ r = embed c ⟨x ξ j⟩ r) → ξ = η := by
    obtain ⟨U,hU,he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hD (d ξ) (e ξ).property
    have hm : d ξ ∈ U ∩ D := he ▸ mem_singleton (d ξ)
    obtain ⟨F,hF⟩ := square_cylinder c hU hm.1
    refine ⟨F, fun η h ↦ ?_⟩
    have hη : d η ∈ U ∩ D := ⟨hF _ (fun r hr ↦ ⟨by simpa [x] using h r hr true,
      by simpa [x] using h r hr false⟩), (e η).property⟩
    rw [he] at hη
    exact e.injective (Subtype.ext (mem_singleton_iff.mp hη).symm)
  choose F hF using hs
  obtain ⟨ξ,η,hne,hmatch⟩ := collide c hc x hinj F
  exact hne (hF ξ η hmatch)

/-- The two-column coloring suffices to refute the catalogue assertion in ZFC. -/
theorem refutes_of_rectangles (hc : Rectangles c) :
    ¬ CardinalInvariantsAndPartitions.TodorcevicConjectureMSquareCountableSpread :=
  refutes_catalogue c (spread_square c hc)

end TopologyByExample.OpenProblems.Solutions.ShaniSquare
