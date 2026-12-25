/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Ranks
public import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Tactic

/-!
# Attaching long products to a compact space

Let `K` be a compact Hausdorff space, `D i` compact Hausdorff spaces and `g i : D i → K` continuous
maps. We add to `K` the open pieces `Rank T × D i`. The points of a piece over a neighbourhood `O`
of a point `p` of `K`, outside a finite union of compact boxes `[0, β] × D i`, belong to a
neighbourhood of `p`. The result is a compact Hausdorff space, which retracts onto `K`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology OnePoint

namespace TopologyByExample.OpenProblems.Resolved

variable (T : Type) {K ι : Type} {D : ι → Type}

/-- The points of `K` with the point at infinity, and the points of the pieces with their
images. -/
def tailSet (g : ∀ i, D i → K) : Set (K × OnePoint (Rank T × Σ i, D i)) :=
  {x | ∀ p : Rank T × Σ i, D i, x.2 = (p : OnePoint (Rank T × Σ i, D i)) → x.1 = g p.2.1 p.2.2}

/-- The space `K` with long products attached. -/
abbrev Tails (g : ∀ i, D i → K) : Type := tailSet T g

namespace Tails

variable {T} {g : ∀ i, D i → K}

/-- The points of the base. -/
def base (g : ∀ i, D i → K) (k : K) : Tails T g :=
  ⟨(k, ∞), fun _ h ↦ (OnePoint.infty_ne_coe _ h).elim⟩

/-- The points of the pieces. -/
def pt (g : ∀ i, D i → K) (a : Rank T) (i : ι) (d : D i) : Tails T g :=
  ⟨(g i d, ((a, ⟨i, d⟩) : Rank T × Σ i, D i)), fun p h ↦ by rw [← OnePoint.coe_injective h]⟩

/-- The retraction to the base. -/
def proj (x : Tails T g) : K := x.val.1

@[simp] theorem proj_base (k : K) : proj (base (T := T) g k) = k := rfl

@[simp] theorem proj_pt (a : Rank T) (i : ι) (d : D i) : proj (pt g a i d) = g i d := rfl

theorem cases (x : Tails T g) : (∃ k, x = base g k) ∨ ∃ a i d, x = pt g a i d := by
  obtain ⟨⟨k, t⟩, hx⟩ := x
  induction t using OnePoint.rec with
  | infty => exact .inl ⟨k, rfl⟩
  | coe p => exact .inr ⟨p.1, p.2.1, p.2.2, Subtype.ext (Prod.ext (hx p rfl) rfl)⟩

theorem base_ne_pt {k : K} {a : Rank T} {i : ι} {d : D i} : base g k ≠ pt g a i d := fun h ↦
  OnePoint.infty_ne_coe _ (congrArg (fun x : Tails T g ↦ x.val.2) h)

theorem base_injective : Function.Injective (base (T := T) g) := fun _ _ h ↦ congrArg proj h

theorem pt_injective {a b : Rank T} {i j : ι} {d : D i} {e : D j} (h : pt g a i d = pt g b j e) :
    a = b ∧ (⟨i, d⟩ : Σ i, D i) = ⟨j, e⟩ :=
  Prod.ext_iff.1 (OnePoint.coe_injective (congrArg (fun x : Tails T g ↦ x.val.2) h))

theorem pt_injective' {a b : Rank T} {i : ι} {d e : D i} (h : pt g a i d = pt g b i e) :
    a = b ∧ d = e := by
  obtain ⟨h1, h2⟩ := pt_injective h
  exact ⟨h1, eq_of_heq (Sigma.mk.inj_iff.1 h2).2⟩

/-- The points of finitely many pieces up to a given level. -/
def box (g : ∀ i, D i → K) (b : Rank T) (Φ : Finset ι) : Set (Tails T g) :=
  {x | ∃ a i d, a ≤ b ∧ i ∈ Φ ∧ x = pt g a i d}

theorem base_notMem_box {k : K} {b : Rank T} {Φ : Finset ι} : base g k ∉ box g b Φ :=
  fun ⟨_, _, _, _, _, h⟩ ↦ base_ne_pt h

theorem pt_mem_box {a b : Rank T} {i : ι} {d : D i} {Φ : Finset ι} :
    pt g a i d ∈ box g b Φ ↔ a ≤ b ∧ i ∈ Φ := by
  refine ⟨fun ⟨a', i', d', h1, h2, h3⟩ ↦ ?_, fun h ↦ ⟨a, i, d, h.1, h.2, rfl⟩⟩
  obtain ⟨rfl, h4⟩ := pt_injective h3
  obtain ⟨rfl, -⟩ := Sigma.mk.inj_iff.1 h4
  exact ⟨h1, h2⟩

section Map

variable {K' ι' : Type} {D' : ι' → Type} {g' : ∀ i, D' i → K'}

/-- The map between two such spaces with the same levels. -/
def map (h : K → K') (e : ι → ι') (m : ∀ i, D i → D' (e i))
    (hm : ∀ i d, h (g i d) = g' (e i) (m i d)) (x : Tails T g) : Tails T g' :=
  ⟨(h x.val.1, OnePoint.map (fun p ↦ (p.1, ⟨e p.2.1, m p.2.1 p.2.2⟩)) x.val.2), by
    obtain ⟨⟨k, t⟩, hx⟩ := x
    intro p hp
    induction t using OnePoint.rec with
    | infty => exact (OnePoint.infty_ne_coe _ hp).elim
    | coe q =>
      have h1 := OnePoint.coe_injective hp
      rw [← h1]
      exact (congrArg h (hx q rfl)).trans (hm _ _)⟩

variable {h : K → K'} {e : ι → ι'} {m : ∀ i, D i → D' (e i)}
  {hm : ∀ i d, h (g i d) = g' (e i) (m i d)}

@[simp] theorem map_base (k : K) : map (T := T) h e m hm (base g k) = base g' (h k) := rfl

@[simp] theorem map_pt (a : Rank T) (i : ι) (d : D i) :
    map h e m hm (pt g a i d) = pt g' a (e i) (m i d) :=
  Subtype.ext (Prod.ext (hm i d) rfl)

end Map

variable [∀ i, TopologicalSpace (D i)]

theorem isOpen_box' (b : Rank T) (Φ : Finset ι) :
    IsOpen {p : Rank T × Σ i, D i | p.1 ≤ b ∧ p.2.1 ∈ Φ} := by
  refine IsOpen.inter (s := {p : Rank T × Σ i, D i | p.1 ≤ b})
    (t := {p : Rank T × Σ i, D i | p.2.1 ∈ Φ}) ((Rank.isOpen_Iic b).preimage continuous_fst) ?_
  have h : IsOpen {q : Σ i, D i | q.1 ∈ Φ} := by
    refine isOpen_sigma_iff.2 fun i ↦ ?_
    change IsOpen {_d : D i | i ∈ Φ}
    exact isOpen_const
  exact h.preimage continuous_snd

theorem exists_box' {C : Set (Rank T × Σ i, D i)} (hC : IsCompact C) :
    ∃ b, ∃ Φ : Finset ι, ∀ p ∈ C, p.1 ≤ b ∧ p.2.1 ∈ Φ := by
  obtain ⟨b, hb⟩ := (hC.image continuous_fst).bddAbove
  obtain ⟨t, ht⟩ := (hC.image continuous_snd).elim_finite_subcover
    (fun i ↦ range (Sigma.mk (β := D) i)) (fun i ↦ isOpen_range_sigmaMk)
    fun q _ ↦ mem_iUnion.2 ⟨q.1, q.2, rfl⟩
  refine ⟨b, t, fun p hp ↦ ⟨hb (mem_image_of_mem _ hp), ?_⟩⟩
  obtain ⟨i, hi, d, hd⟩ := mem_iUnion₂.1 (ht (mem_image_of_mem _ hp))
  rw [← hd]
  exact hi

section Compact

variable [∀ i, CompactSpace (D i)]

theorem isCompact_box' (b : Rank T) (Φ : Finset ι) :
    IsCompact {p : Rank T × Σ i, D i | p.1 ≤ b ∧ p.2.1 ∈ Φ} := by
  have h : {p : Rank T × Σ i, D i | p.1 ≤ b ∧ p.2.1 ∈ Φ} =
      Iic b ×ˢ ⋃ i ∈ Φ, range (Sigma.mk i) := by
    ext ⟨a, i, d⟩
    simp only [mem_ofPred_eq, mem_prod, mem_Iic, mem_iUnion, mem_range, exists_prop]
    refine and_congr_right fun _ ↦ ⟨fun h ↦ ⟨i, h, d, rfl⟩, ?_⟩
    rintro ⟨j, hj, e, he⟩
    obtain ⟨rfl, -⟩ := Sigma.mk.inj_iff.1 he
    exact hj
  rw [h]
  exact (Rank.isCompact_Iic b).prod
    (Φ.finite_toSet.isCompact_biUnion fun i _ ↦ isCompact_range continuous_sigmaMk)

theorem weaklyLocallyCompactSpace : WeaklyLocallyCompactSpace (Rank T × Σ i, D i) := by
  classical
  exact ⟨fun p ↦ ⟨_, isCompact_box' p.1 {p.2.1},
    (isOpen_box' p.1 {p.2.1}).mem_nhds ⟨le_rfl, Finset.mem_singleton_self _⟩⟩⟩

end Compact

variable [TopologicalSpace K]

theorem continuous_proj : Continuous (proj : Tails T g → K) := continuous_subtypeVal.fst

theorem continuous_base : Continuous (base (T := T) g) :=
  (continuous_id.prodMk continuous_const).subtype_mk _

theorem continuous_pt (hg : ∀ i, Continuous (g i)) (i : ι) :
    Continuous fun p : Rank T × D i ↦ pt g p.1 i p.2 := by
  refine .subtype_mk (.prodMk ((hg i).comp continuous_snd) ?_) _
  refine OnePoint.continuous_coe.comp (.prodMk continuous_fst ?_)
  exact continuous_sigmaMk.comp continuous_snd

variable [∀ i, CompactSpace (D i)] [∀ i, T2Space (D i)]

theorem isClopen_box (b : Rank T) (Φ : Finset ι) : IsClopen (box g b Φ) := by
  let C := {p : Rank T × Σ i, D i | p.1 ≤ b ∧ p.2.1 ∈ Φ}
  have h : box g b Φ = (fun x : Tails T g ↦ x.val.2) ⁻¹'
      ((↑) '' C : Set (OnePoint (Rank T × Σ i, D i))) := by
    ext x
    rcases cases x with ⟨k, rfl⟩ | ⟨a, i, d, rfl⟩
    · refine iff_of_false base_notMem_box ?_
      rintro ⟨p, -, hp⟩
      exact OnePoint.coe_ne_infty _ hp
    · rw [pt_mem_box]
      refine ⟨fun h ↦ ⟨(a, ⟨i, d⟩), h, rfl⟩, ?_⟩
      rintro ⟨p, hp, h⟩
      obtain rfl := OnePoint.coe_injective h
      exact hp
  rw [h]
  have hc : Continuous fun x : Tails T g ↦ x.val.2 := continuous_subtypeVal.snd
  have hC := isCompact_box' (D := D) b Φ
  exact ⟨(OnePoint.isClosed_image_coe.2 ⟨hC.isClosed, hC⟩).preimage hc,
    (OnePoint.isOpen_image_coe.2 (isOpen_box' b Φ)).preimage hc⟩

omit [∀ i, CompactSpace (D i)] [∀ i, T2Space (D i)] in
theorem isClosed_tailSet [T2Space K] (hg : ∀ i, Continuous (g i)) : IsClosed (tailSet T g) := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  rintro ⟨k, t⟩ hx
  simp only [tailSet, mem_compl_iff, mem_ofPred_eq, not_forall] at hx
  obtain ⟨p, rfl, hp⟩ := hx
  have hG : Continuous fun p : Rank T × Σ i, D i ↦ g p.2.1 p.2.2 :=
    (show Continuous fun q : Σ i, D i ↦ g q.1 q.2 from continuous_sigma hg).comp continuous_snd
  obtain ⟨U, V, hU, hV, hkU, hpV, hUV⟩ := t2_separation hp
  refine mem_of_superset (prod_mem_nhds (hU.mem_nhds hkU)
    ((OnePoint.isOpen_image_coe.2 (hV.preimage hG)).mem_nhds (mem_image_of_mem _ hpV))) ?_
  rintro ⟨k', _⟩ ⟨hk', q, hq, rfl⟩ h
  have h1 : k' = _ := h q rfl
  exact hUV.le_bot ⟨hk', h1 ▸ hq⟩

omit [∀ i, CompactSpace (D i)] [∀ i, T2Space (D i)] in
theorem compactSpace [CompactSpace K] [T2Space K] (hg : ∀ i, Continuous (g i)) :
    CompactSpace (Tails T g) :=
  isCompact_iff_compactSpace.1 (isClosed_tailSet hg).isCompact

theorem t2Space [T2Space K] : T2Space (Tails T g) := by
  have := weaklyLocallyCompactSpace (T := T) (D := D)
  infer_instance

omit [∀ i, CompactSpace (D i)] [∀ i, T2Space (D i)] in
theorem mem_nhds_pt {a : Rank T} {i : ι} {d : D i}
    {O : Set (Tails T g)} (h : {p : Rank T × D i | pt g p.1 i p.2 ∈ O} ∈ 𝓝 (a, d)) :
    O ∈ 𝓝 (pt g a i d) := by
  obtain ⟨U, hU, V, hV, hUV⟩ := mem_nhds_prod_iff.1 h
  obtain ⟨U', hU', hUo, haU⟩ := mem_nhds_iff.1 hU
  obtain ⟨V', hV', hVo, hdV⟩ := mem_nhds_iff.1 hV
  have h1 : IsOpen ((↑) '' (U' ×ˢ (Sigma.mk i '' V')) : Set (OnePoint (Rank T × Σ i, D i))) :=
    OnePoint.isOpen_image_coe.2 (hUo.prod (isOpenMap_sigmaMk _ hVo))
  have h2 := h1.preimage (continuous_subtypeVal.snd : Continuous fun x : Tails T g ↦ x.val.2)
  refine mem_of_superset (h2.mem_nhds ⟨(a, ⟨i, d⟩), ⟨haU, mem_image_of_mem _ hdV⟩, rfl⟩) ?_
  rintro x ⟨⟨a', q⟩, ⟨ha', d', hd', rfl⟩, hx⟩
  rcases cases x with ⟨k, rfl⟩ | ⟨a'', i'', d'', rfl⟩
  · exact (OnePoint.coe_ne_infty _ hx).elim
  · obtain ⟨rfl, h3⟩ := Prod.ext_iff.1 (OnePoint.coe_injective hx)
    obtain ⟨rfl, h4⟩ := Sigma.mk.inj_iff.1 h3
    obtain rfl := eq_of_heq h4
    exact hUV (show (_, _) ∈ U ×ˢ V from ⟨hU' ha', hV' hd'⟩)

theorem mem_nhds_base {k : K} {O : Set (Tails T g)} : O ∈ 𝓝 (base g k) ↔
    ∃ U ∈ 𝓝 k, ∃ b Φ, ∀ x, proj x ∈ U → x ∉ box g b Φ → x ∈ O := by
  constructor
  · intro h
    obtain ⟨O', hO', hO''⟩ := mem_nhds_subtype _ _ _ |>.1 h
    obtain ⟨U, hU, V, hV, hUV⟩ := mem_nhds_prod_iff.1 hO'
    obtain ⟨C, ⟨-, hC⟩, hCV⟩ :=
      (OnePoint.hasBasis_nhds_infty (X := Rank T × Σ i, D i)).mem_iff.1 hV
    obtain ⟨b, Φ, hb⟩ := exists_box' hC
    refine ⟨U, hU, b, Φ, fun x hx hxb ↦ hO'' (hUV ⟨hx, hCV ?_⟩)⟩
    rcases cases x with ⟨k', rfl⟩ | ⟨a, i, d, rfl⟩
    · exact .inr rfl
    · exact .inl ⟨_, fun h ↦ hxb (pt_mem_box.2 (hb _ h)), rfl⟩
  · rintro ⟨U, hU, b, Φ, h⟩
    filter_upwards [continuous_proj.continuousAt.preimage_mem_nhds (by exact hU),
      (isClopen_box b Φ).compl.isOpen.mem_nhds base_notMem_box] with x h1 h2 using h x h1 h2

theorem isOpen_iff (hg : ∀ i, Continuous (g i)) {O : Set (Tails T g)} : IsOpen O ↔
    (∀ i, IsOpen {p : Rank T × D i | pt g p.1 i p.2 ∈ O}) ∧ ∀ k, base g k ∈ O →
      ∃ U ∈ 𝓝 k, ∃ b Φ, ∀ x, proj x ∈ U → x ∉ box g b Φ → x ∈ O := by
  refine ⟨fun h ↦ ⟨fun i ↦ h.preimage (continuous_pt hg i), fun k hk ↦
    mem_nhds_base.1 (h.mem_nhds hk)⟩, fun ⟨h1, h2⟩ ↦ isOpen_iff_mem_nhds.2 fun x hx ↦ ?_⟩
  rcases cases x with ⟨k, rfl⟩ | ⟨a, i, d, rfl⟩
  · exact mem_nhds_base.2 (h2 k hx)
  · exact mem_nhds_pt ((h1 i).mem_nhds hx)

section Map

variable {K' ι' : Type} {D' : ι' → Type} {g' : ∀ i, D' i → K'} {h : K → K'} {e : ι → ι'}
  {m : ∀ i, D i → D' (e i)} {hm : ∀ i d, h (g i d) = g' (e i) (m i d)}

theorem continuous_map [TopologicalSpace K'] [∀ i, TopologicalSpace (D' i)]
    [∀ i, CompactSpace (D' i)] [∀ i, T2Space (D' i)]
    (hg' : ∀ i, Continuous (g' i)) (hh : Continuous h) (hmc : ∀ i, Continuous (m i))
    (he : ∀ Φ : Finset ι', {i | e i ∈ Φ}.Finite) : Continuous (map (T := T) h e m hm) := by
  refine continuous_iff_continuousAt.2 fun x O hO ↦ ?_
  rcases cases x with ⟨k, rfl⟩ | ⟨a, i, d, rfl⟩
  · rw [map_base] at hO
    obtain ⟨U, hU, b, Φ, hx⟩ := mem_nhds_base.1 hO
    refine mem_nhds_base.2 ⟨h ⁻¹' U, hh.continuousAt.preimage_mem_nhds hU, b, (he Φ).toFinset,
      fun x h1 h2 ↦ hx _ h1 fun h3 ↦ h2 ?_⟩
    rcases cases x with ⟨k, rfl⟩ | ⟨a, i, d, rfl⟩
    · exact (base_notMem_box h3).elim
    · rw [map_pt, pt_mem_box] at h3
      exact pt_mem_box.2 ⟨h3.1, by simpa using h3.2⟩
  · refine mem_nhds_pt ?_
    have h1 : Continuous fun p : Rank T × D i ↦ pt g' p.1 (e i) (m i p.2) :=
      (continuous_pt hg' (e i)).comp (continuous_fst.prodMk ((hmc i).comp continuous_snd))
    have h2 := h1.continuousAt.preimage_mem_nhds (x := (a, d)) (by rwa [map_pt] at hO)
    filter_upwards [h2] with p hp
    change map h e m hm (pt g p.1 i p.2) ∈ O
    rw [map_pt]
    exact hp

end Map

end Tails

end TopologyByExample.OpenProblems.Resolved
