/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.MarkerTree

/-!
# Markers make a railway tree rigid

A *marking* of a railway tree (`MarkerTree.Data`) chooses in every non-root piece a finite set
`R ν` containing the root, of size `m ν`, with `m` injective, `‖r‖ ≤ 1 / m ν` on `R ν`, such that
inside the piece `R ν` is not split by any clopen set while any two other points are; the root piece
is totally separated. Attachment points avoid the sets `R ν`, are dense in every piece and, off the
root, accumulate at every point.

The *quasi-class* `qclass x` of a point is the set of points that no clopen set separates from `x`.
In the tree the quasi-classes are the singletons and the *markers* `M ν` (the copies of `R ν`)
(`qclass_eq_marker`, `qclass_eq_singleton`). A homeomorphism preserves quasi-classes and their
sizes, so it maps each marker to itself (`map_mem_marker`). Markers of shrinking size accumulate at
every point of every non-root piece (`exists_child_near`), so a homeomorphism fixes those points;
they are dense, so the tree is rigid (`eq_refl`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped lp

namespace TopologyByExample.MarkerTree

/-! ### Quasi-classes -/

section QClass

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The points that no clopen set separates from `x`. -/
def qclass (x : X) : Set X := {y | ∀ U : Set X, IsClopen U → x ∈ U → y ∈ U}

theorem mem_qclass_self (x : X) : x ∈ qclass x := fun _ _ h ↦ h

/-- The quasi-class of a point of `X × Bool` lies in one sheet. -/
theorem qclass_prod (x : X) (b : Bool) : qclass (x, b) = qclass x ×ˢ {b} := by
  ext ⟨y, c⟩
  simp only [mem_prod, mem_singleton_iff]
  constructor
  · intro hy
    refine ⟨fun U hU hxU ↦ (hy (U ×ˢ univ) (hU.prod isClopen_univ) ⟨hxU, mem_univ _⟩).1, ?_⟩
    exact (hy (univ ×ˢ {b}) (isClopen_univ.prod (isClopen_discrete _))
      ⟨mem_univ _, rfl⟩).2
  · rintro ⟨hy, rfl⟩ S hS hxS
    exact hy ((fun z ↦ (z, c)) ⁻¹' S) (hS.preimage (continuous_id.prodMk continuous_const)) hxS

theorem ncard_qclass_prod (x : X) (b : Bool) : (qclass (x, b)).ncard = (qclass x).ncard := by
  rw [qclass_prod, Set.prod_singleton,
    Set.ncard_image_of_injective _ fun _ _ h ↦ congrArg Prod.fst h]

/-- Homeomorphisms map quasi-classes onto quasi-classes. -/
theorem image_qclass (h : X ≃ₜ Y) (x : X) : h '' qclass x = qclass (h x) := by
  ext y
  constructor
  · rintro ⟨z, hz, rfl⟩ U hU hx
    exact hz (h ⁻¹' U) (hU.preimage h.continuous) hx
  · intro hy
    refine ⟨h.symm y, fun U hU hx ↦ ?_, h.apply_symm_apply y⟩
    have := hy (h.symm ⁻¹' U) (hU.preimage h.symm.continuous) (by simpa using hx)
    simpa using this

end QClass

variable {V : Type*} [NormedAddCommGroup V]

namespace Data

variable {D : Data V}

theorem vec_cons_zero (k : ℕ) (μ : List ℕ) : D.vec (k :: μ) 0 = D.vec μ (D.att μ k) := by
  rw [vec, lp.single_zero, add_zero]

end Data

namespace Data

variable (D : Data V)

/-- The coordinate map of a node, into its piece. -/
def coordMap (ν : List ℕ) : D.carrier → D.piece ν := fun x ↦ ⟨x.val ν, (x.property ν).1⟩

theorem continuous_coordMap (ν : List ℕ) : Continuous (D.coordMap ν) :=
  ((continuous_coord ν).comp continuous_subtypeVal).subtype_mk _

/-- The copy of a piece in the tree. -/
def vecMap (ν : List ℕ) : D.piece ν → D.carrier := fun p ↦ ⟨D.vec ν p, Data.vec_mem p.property⟩

theorem continuous_vecMap (ν : List ℕ) : Continuous (D.vecMap ν) :=
  ((Data.continuous_vec ν).comp continuous_subtypeVal).subtype_mk _

end Data

/-- A marking of a railway tree. -/
structure Marking (D : Data V) where
  /-- The marker set of a piece. -/
  R : List ℕ → Set V
  /-- The size of the marker of a piece. -/
  m : List ℕ → ℕ
  R_nil : R [] = ∅
  R_subset : ∀ ν, R ν ⊆ D.piece ν
  zero_mem_R : ∀ k ν, (0 : V) ∈ R (k :: ν)
  att_not_mem : ∀ ν k, D.att ν k ∉ R ν
  /-- Inside a piece, two points not both in the marker set are split by a clopen set. -/
  sep : ∀ ν (p q : D.piece ν), p ≠ q → ¬ (p.val ∈ R ν ∧ q.val ∈ R ν) →
    ∃ S : Set (D.piece ν), IsClopen S ∧ p ∈ S ∧ q ∉ S
  /-- Inside a piece, no clopen set splits the marker set. -/
  insep : ∀ ν (p q : D.piece ν), p.val ∈ R ν → q.val ∈ R ν →
    ∀ S : Set (D.piece ν), IsClopen S → p ∈ S → q ∈ S
  ncard_eq : ∀ k ν, (R (k :: ν)).ncard = m (k :: ν)
  two_le : ∀ k ν, 2 ≤ m (k :: ν)
  m_injective : ∀ k ν k' ν', m (k :: ν) = m (k' :: ν') → k :: ν = k' :: ν'
  norm_le : ∀ k ν, ∀ r ∈ R (k :: ν), ‖r‖ ≤ (m (k :: ν) : ℝ)⁻¹
  dense_nil : D.piece [] ⊆ closure (range (D.att []))
  dense_cons : ∀ k ν, ∀ p ∈ D.piece (k :: ν), ∀ n, p ∈ closure (D.att (k :: ν) '' Ici n)

namespace Marking

variable {D : Data V} (Mk : Marking D)

/-- The marker of the node `ν`, as a set of points of the tree. -/
def M (ν : List ℕ) : Set D.carrier := {x | D.Passes x.val ν ∧ x.val ν ∈ Mk.R ν}

theorem eq_vec_of_mem_M {ν : List ℕ} {x : D.carrier} (hx : x ∈ Mk.M ν) :
    x.val = D.vec ν (x.val ν) :=
  Data.eq_vec_of_not_att x.property hx.1 fun k hk ↦ Mk.att_not_mem ν k (hk ▸ hx.2)

theorem eq_of_mem_M {ν ν' : List ℕ} {x : D.carrier} (hx : x ∈ Mk.M ν) (hx' : x ∈ Mk.M ν') :
    ν = ν' := by
  have key : ∀ {a b : List ℕ}, x ∈ Mk.M a → x ∈ Mk.M b → a <:+ b → a = b := by
    intro a b ha hb hab
    by_contra hne
    obtain ⟨k, hk⟩ := Data.exists_cons_suffix hab hne
    exact Mk.att_not_mem a k ((hb.1.of_suffix hk).2 ▸ ha.2)
  rcases Data.suffix_or_suffix_of_passes hx.1 hx'.1 with h | h
  · exact key hx hx' h
  · exact (key hx' hx h).symm

/-- No clopen set splits a marker. -/
theorem M_subset_qclass {ν : List ℕ} {x y : D.carrier} (hx : x ∈ Mk.M ν) (hy : y ∈ Mk.M ν) :
    y ∈ qclass x := by
  intro U hU hxU
  have hxe : D.vecMap ν (D.coordMap ν x) = x := Subtype.ext (Mk.eq_vec_of_mem_M hx).symm
  have hye : D.vecMap ν (D.coordMap ν y) = y := Subtype.ext (Mk.eq_vec_of_mem_M hy).symm
  have h := Mk.insep ν (D.coordMap ν x) (D.coordMap ν y) hx.2 hy.2 _
    (hU.preimage (D.continuous_vecMap ν)) (by simpa [hxe] using hxU)
  simpa [hye] using h

/-- Two points not separated by any clopen set lie in a common marker. -/
theorem exists_M_of_mem_qclass {x y : D.carrier} (hne : x ≠ y) (h : y ∈ qclass x) :
    ∃ ν, x ∈ Mk.M ν ∧ y ∈ Mk.M ν := by
  obtain ⟨μ, hxμ, hyμ, hdeep⟩ :=
    Data.exists_deepest x.property y.property fun he ↦ hne (Subtype.ext he)
  by_cases hpq : x.val μ = y.val μ
  · by_cases ha : ∃ k, x.val μ = D.att μ k
    · obtain ⟨k, hk⟩ := ha
      exact (hdeep k ⟨⟨hxμ, hk⟩, hyμ, hpq ▸ hk⟩).elim
    · push Not at ha
      exact (hne (Subtype.ext
        (Data.eq_of_passes_of_not_att x.property y.property hxμ hyμ hpq ha))).elim
  · by_cases hR : x.val μ ∈ Mk.R μ ∧ y.val μ ∈ Mk.R μ
    · exact ⟨μ, ⟨hxμ, hR.1⟩, ⟨hyμ, hR.2⟩⟩
    · obtain ⟨S, hS, hxS, hyS⟩ := Mk.sep μ (D.coordMap μ x) (D.coordMap μ y)
        (fun he ↦ hpq (congrArg Subtype.val he)) hR
      exact (hyS (h _ (hS.preimage (D.continuous_coordMap μ)) hxS)).elim

/-- The quasi-class of a point of a marker is the marker. -/
theorem qclass_eq_marker {ν : List ℕ} {x : D.carrier} (hx : x ∈ Mk.M ν) : qclass x = Mk.M ν := by
  ext y
  refine ⟨fun hy ↦ ?_, fun hy ↦ Mk.M_subset_qclass hx hy⟩
  by_cases hxy : x = y
  · exact hxy ▸ hx
  · obtain ⟨ν', hx', hy'⟩ := Mk.exists_M_of_mem_qclass hxy hy
    exact Mk.eq_of_mem_M hx' hx ▸ hy'

/-- The quasi-class of a point outside every marker is a singleton. -/
theorem qclass_eq_singleton {x : D.carrier} (hx : ∀ ν, x ∉ Mk.M ν) : qclass x = {x} := by
  ext y
  refine ⟨fun hy ↦ ?_, fun hy ↦ hy ▸ mem_qclass_self x⟩
  by_contra hxy
  obtain ⟨ν, hx', -⟩ := Mk.exists_M_of_mem_qclass (Ne.symm hxy) hy
  exact hx ν hx'

theorem M_nil : Mk.M [] = ∅ := by
  ext x; simp [M, Mk.R_nil]

/-- A marker has `m ν` points. -/
theorem ncard_M (k : ℕ) (ν : List ℕ) : (Mk.M (k :: ν)).ncard = Mk.m (k :: ν) := by
  have heq : Mk.M (k :: ν) = Subtype.val ⁻¹' (D.vec (k :: ν) '' Mk.R (k :: ν)) := by
    ext x
    constructor
    · intro hx
      exact ⟨x.val (k :: ν), hx.2, (Mk.eq_vec_of_mem_M hx).symm⟩
    · rintro ⟨r, hr, hxr⟩
      refine ⟨?_, ?_⟩
      · rw [← hxr]; exact Data.passes_vec _ _
      · rw [← hxr, Data.vec_apply_self]; exact hr
  rw [heq, Set.ncard_preimage_of_injective_subset_range Subtype.val_injective,
    Set.ncard_image_of_injective _ (Data.isometry_vec _).injective, Mk.ncard_eq]
  rintro _ ⟨r, hr, rfl⟩
  exact ⟨⟨_, Data.vec_mem (Mk.R_subset _ hr)⟩, rfl⟩

/-- A point whose quasi-class has the size of a marker lies in that marker. -/
theorem mem_M_of_ncard {k : ℕ} {ν : List ℕ} {y : D.carrier}
    (hcard : (qclass y).ncard = Mk.m (k :: ν)) : y ∈ Mk.M (k :: ν) := by
  by_cases hin : ∃ ν', y ∈ Mk.M ν'
  · obtain ⟨ν', hν'⟩ := hin
    rw [Mk.qclass_eq_marker hν'] at hcard
    cases ν' with
    | nil => rw [Mk.M_nil] at hν'; exact hν'.elim
    | cons k' ν'' =>
      rw [Mk.ncard_M] at hcard
      exact Mk.m_injective _ _ _ _ hcard ▸ hν'
  · push Not at hin
    rw [Mk.qclass_eq_singleton hin, Set.ncard_singleton] at hcard
    have := Mk.two_le k ν
    omega

/-- A homeomorphism of the tree maps every marker into itself. -/
theorem map_mem_marker (h : D.carrier ≃ₜ D.carrier) {k : ℕ} {ν : List ℕ} {x : D.carrier}
    (hx : x ∈ Mk.M (k :: ν)) : h x ∈ Mk.M (k :: ν) := by
  refine Mk.mem_M_of_ncard ?_
  rw [← image_qclass, Mk.qclass_eq_marker hx, Set.ncard_image_of_injective _ h.injective,
    Mk.ncard_M]

/-- A homeomorphism of the doubled tree maps every marker sheet into the marker. -/
theorem map_mem_marker_prod (g : D.carrier × Bool ≃ₜ D.carrier × Bool) {k : ℕ} {ν : List ℕ}
    {x : D.carrier} (hx : x ∈ Mk.M (k :: ν)) (b : Bool) : (g (x, b)).1 ∈ Mk.M (k :: ν) := by
  refine Mk.mem_M_of_ncard ?_
  rw [← ncard_qclass_prod _ (g (x, b)).2, ← image_qclass, qclass_prod, Mk.qclass_eq_marker hx,
    Set.ncard_image_of_injective _ g.injective, Set.prod_singleton,
    Set.ncard_image_of_injective _ fun _ _ h ↦ congrArg Prod.fst h, Mk.ncard_M]

/-- Points of a marker are close to the attachment point. -/
theorem dist_le_of_mem_M {k : ℕ} {ν : List ℕ} {x : D.carrier} (hx : x ∈ Mk.M (k :: ν)) :
    dist x.val (D.vec ν (D.att ν k)) ≤ (Mk.m (k :: ν) : ℝ)⁻¹ := by
  rw [Mk.eq_vec_of_mem_M hx, ← Data.vec_cons_zero, Data.dist_vec, dist_zero_right]
  exact Mk.norm_le k ν _ hx.2

/-- Children with small markers are attached arbitrarily close to every point of a non-root
piece. -/
theorem exists_child_near {j : ℕ} {μ : List ℕ} {p : V} (hp : p ∈ D.piece (j :: μ)) {δ ε : ℝ}
    (hδ : 0 < δ) (hε : 0 < ε) : ∃ k, dist (D.att (j :: μ) k) p < δ ∧
      ((Mk.m (k :: j :: μ) : ℝ))⁻¹ < ε := by
  obtain ⟨N, hN⟩ := exists_nat_gt ε⁻¹
  have hfin : {k : ℕ | Mk.m (k :: j :: μ) < N}.Finite := by
    refine (Set.finite_lt_nat N).preimage ?_
    intro a _ b _ hab
    simpa using Mk.m_injective _ _ _ _ hab
  obtain ⟨n, hn⟩ := hfin.bddAbove
  obtain ⟨_, ⟨k, hk, rfl⟩, hkd⟩ :=
    Metric.mem_closure_iff.mp (Mk.dense_cons j μ p hp (n + 1)) δ hδ
  refine ⟨k, by rwa [dist_comm], ?_⟩
  have hkN : N ≤ Mk.m (k :: j :: μ) := by
    by_contra hlt
    have := hn (show k ∈ {k : ℕ | Mk.m (k :: j :: μ) < N} from not_le.mp hlt)
    simp only [mem_Ici] at hk
    omega
  have hm : (0 : ℝ) < Mk.m (k :: j :: μ) := by
    have := Mk.two_le k (j :: μ); exact_mod_cast (by omega : 0 < Mk.m (k :: j :: μ))
  rw [inv_lt_comm₀ hm hε]
  exact lt_of_lt_of_le hN (by exact_mod_cast hkN)

include Mk in
/-- Points of non-root pieces are dense in the tree. -/
theorem dense_nonroot : Dense {x : D.carrier | ∃ j μ, ∃ p ∈ D.piece (j :: μ),
    x.val = D.vec (j :: μ) p} := by
  intro x
  rw [Metric.mem_closure_iff]
  intro ε hε
  obtain ⟨μ, -, hμ⟩ := Data.exists_vec_near x.property (half_pos hε)
  cases μ with
  | cons j μ' =>
    exact ⟨⟨_, Data.vec_mem (x.property _).1⟩, ⟨j, μ', _, (x.property _).1, rfl⟩,
      lt_trans hμ (half_lt_self hε)⟩
  | nil =>
    obtain ⟨_, ⟨k, rfl⟩, hk⟩ :=
      Metric.mem_closure_iff.mp (Mk.dense_nil (x.property []).1) (ε / 2) (half_pos hε)
    refine ⟨⟨D.vec [k] 0, Data.vec_mem (D.zero_mem k [])⟩, ⟨k, [], 0, D.zero_mem k [], rfl⟩, ?_⟩
    change dist x.val (D.vec [k] 0) < ε
    rw [Data.vec_cons_zero]
    calc dist x.val (D.vec [] (D.att [] k))
        ≤ dist x.val (D.vec [] (x.val [])) + dist (D.vec [] (x.val [])) (D.vec [] (D.att [] k)) :=
          dist_triangle _ _ _
      _ < ε / 2 + ε / 2 := by rw [Data.dist_vec]; exact add_lt_add hμ hk
      _ = ε := add_halves ε

include Mk in
/-- A continuous self-map of a marked railway tree mapping every marker into itself is the
identity. -/
theorem eq_self_of_mapsTo {h : D.carrier → D.carrier} (hc : Continuous h)
    (hM : ∀ k ν x, x ∈ Mk.M (k :: ν) → h x ∈ Mk.M (k :: ν)) (x : D.carrier) : h x = x := by
  have hfix : ∀ x ∈ {x : D.carrier | ∃ j μ, ∃ p ∈ D.piece (j :: μ), x.val = D.vec (j :: μ) p},
      h x = x := by
    rintro y ⟨j, μ, p, hp, hy⟩
    by_contra hne
    set ε := dist (h y) y with hε_def
    have hε : 0 < ε := dist_pos.mpr hne
    obtain ⟨δ, hδ, hδh⟩ := Metric.continuous_iff.mp hc y (ε / 3) (by positivity)
    obtain ⟨k, hkδ, hkm⟩ := Mk.exists_child_near hp (lt_min hδ (by positivity : 0 < ε / 3))
      (by positivity : 0 < ε / 3)
    let α : D.carrier := ⟨D.vec (j :: μ) (D.att (j :: μ) k), Data.vec_mem (D.att_mem _ _)⟩
    have hαM : α ∈ Mk.M (k :: j :: μ) := by
      refine ⟨⟨Data.passes_vec _ _, Data.vec_apply_self _ _⟩, ?_⟩
      change D.vec (j :: μ) (D.att (j :: μ) k) (k :: j :: μ) ∈ _
      rw [Data.vec_apply_of_not_suffix]
      · exact Mk.zero_mem_R _ _
      · intro hs; have := hs.length_le; simp at this
    have hαy : dist α y < min δ (ε / 3) := by
      change dist (D.vec (j :: μ) (D.att (j :: μ) k)) y.val < _
      rw [hy, Data.dist_vec]; exact hkδ
    have h1 : dist (h α) (h y) < ε / 3 := hδh α (lt_of_lt_of_le hαy (min_le_left _ _))
    have h2 : dist (h α) α ≤ (Mk.m (k :: j :: μ) : ℝ)⁻¹ :=
      Mk.dist_le_of_mem_M (hM _ _ _ hαM)
    have h3 : dist α y < ε / 3 := lt_of_lt_of_le hαy (min_le_right _ _)
    have : ε < ε := calc
      ε = dist (h y) y := rfl
      _ ≤ dist (h y) (h α) + dist (h α) α + dist α y := dist_triangle4 _ _ _ _
      _ < ε / 3 + ε / 3 + ε / 3 := by
          rw [dist_comm (h y)]; linarith
      _ = ε := by ring
    exact lt_irrefl _ this
  have heq : Set.EqOn h id _ := hfix
  have hall := heq.closure hc continuous_id
  rw [(Mk.dense_nonroot).closure_eq] at hall
  exact hall (mem_univ x)

include Mk in
/-- A marked railway tree is rigid. -/
theorem eq_refl (h : D.carrier ≃ₜ D.carrier) : h = Homeomorph.refl _ :=
  Homeomorph.ext (Mk.eq_self_of_mapsTo h.continuous fun _ _ _ hx ↦ Mk.map_mem_marker h hx)

include Mk in
/-- A homeomorphism of the doubled tree preserves the first coordinate. -/
theorem fst_eq_of_prod (g : D.carrier × Bool ≃ₜ D.carrier × Bool) (x : D.carrier) (b : Bool) :
    (g (x, b)).1 = x :=
  Mk.eq_self_of_mapsTo (h := fun y ↦ (g (y, b)).1)
    (continuous_fst.comp (g.continuous.comp (continuous_id.prodMk continuous_const)))
    (fun _ _ _ hy ↦ Mk.map_mem_marker_prod g hy b) x

end Marking

end TopologyByExample.MarkerTree
