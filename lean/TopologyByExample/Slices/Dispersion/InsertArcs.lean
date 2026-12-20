/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.ReplacementArcs
public import TopologyByExample.Slices.Dispersion.ReplaceTopology
import all TopologyByExample.Slices.Dispersion.BridgeArcs
import Mathlib.Tactic.TypeStar

/-!
# Reflecting arcs under point replacement

An embedded arc that meets a fibre twice stays in it. Otherwise the arc lies
in a section and projects to an arc. Consequently both projections and fibre
traces of arc-connected subspaces are arc connected. For the local property,
the collar also forces whole nearby fibres to be arc connected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Function
open scoped unitInterval

namespace TopologyByExample.Pilot.Replacement

open PilotBridge

variable {B : Type*} {F : B → Type*} [TopologicalSpace B] [T1Space B]
  [∀ b, TopologicalSpace (F b)]

section Projection

variable {X : Type*} [TopologicalSpace X] [T2Space X] [PreconnectedSpace X]
  {p : X → Replacement F}

/-- If a connected Hausdorff subspace contains two points over one site, it
lies in that fibre. The trace of the fibre is both closed and open. -/
theorem confined_to_fibre (hp : IsEmbedding p) {a b : X} (hn : a ≠ b)
    (he : (p a).base = (p b).base) (t : X) : (p t).base = (p a).base := by
  let S := {x | (p x).base = (p a).base}
  have hc : IsClosed S := isClosed_singleton.preimage (continuous_base.comp hp.continuous)
  have ho : IsOpen S := by
    rw [isOpen_iff_forall_mem_open]
    intro x hx
    obtain ⟨y, hy, hxy⟩ : ∃ y ∈ S, x ≠ y := by
      by_cases h : x = a
      · exact ⟨b, he.symm, h ▸ hn⟩
      · exact ⟨a, rfl, h⟩
    obtain ⟨U, V, hu, hv, hux, hvy, hd⟩ := t2_separation hxy
    obtain ⟨W, hw, rfl⟩ := hp.isInducing.isOpen_iff.mp hv
    obtain ⟨A, ha, hya, hwa⟩ := collar hw hvy
    refine ⟨U ∩ (base ∘ p) ⁻¹' A, ?_, hu.inter (ha.preimage
      (continuous_base.comp hp.continuous)), hux, ?_⟩
    · intro z hz
      have h : (p z).base = (p y).base := by
        by_contra hne
        exact disjoint_left.mp hd hz.1 (hwa _ hz.2 hne)
      exact h.trans hy
    · change (p x).base ∈ A
      rwa [show (p x).base = (p y).base from Eq.trans hx (Eq.symm hy)]
  exact (IsClopen.eq_univ (s := S) ⟨hc, ho⟩ ⟨a, rfl⟩).symm.subset (mem_univ t)

/-- Any embedded connected Hausdorff subspace meeting two distinct fibres
projects homeomorphically onto its image. -/
theorem embedding_projection [∀ b, Nonempty (F b)] (hp : IsEmbedding p) {a b : X}
    (hn : (p a).base ≠ (p b).base) : IsEmbedding (base ∘ p) := by
  have hi : Injective (base ∘ p) := by
    intro x y h
    by_contra hne
    have hc := confined_to_fibre hp hne h
    exact hn ((hc a).trans (hc b).symm)
  have hs (c : B) : ∃ z : F c, ∀ x, (p x).base = c → mk c z = p x := by
    by_cases h : ∃ y, (p y).base = c
    · obtain ⟨y, rfl⟩ := h
      exact ⟨(p y).point, fun x hx ↦ congrArg p (hi hx).symm⟩
    exact ⟨Classical.ofNonempty, fun x hx ↦ (h ⟨x, hx⟩).elim⟩
  choose s hs using hs
  apply (embedding_select s).of_comp_iff.mp
  have he : select s ∘ (base ∘ p) = p := funext fun x ↦ hs _ x rfl
  rwa [he]

end Projection

/-- An arc-connected subspace has arc-connected trace on each fibre. -/
theorem arcConnected_trace {U : Set (Replacement F)} (hu : ArcConnectedSpace U) (b : B) :
    ArcConnectedSpace ↥(mk b ⁻¹' U) := by
  apply (arcs_iff _).mpr
  intro x hx y hy hne
  have hi := embedding_mk (F := F) b
  obtain ⟨p, hp, ht⟩ := (arcs_iff _).mp hu _ hx _ hy (hi.injective.ne hne)
  have hc := confined_to_fibre hp (zero_ne_one : (0 : I) ≠ 1)
    (by rw [p.source, p.target])
  have lift (t : I) : ∃ z, mk b z = p t := by
    change p t ∈ range (mk b)
    rw [range_mk]
    change (p t).base = b
    simpa only [p.source] using hc t
  choose q hq using lift
  have he : mk b ∘ q = p := funext hq
  have hq' : IsEmbedding q := hi.of_comp_iff.mp (he.symm ▸ hp)
  let r : Path x y := {
    toFun := q
    continuous_toFun := hq'.continuous
    source' := hi.injective ((hq 0).trans p.source)
    target' := hi.injective ((hq 1).trans p.target) }
  exact ⟨r, hq', fun t ↦ show mk b (q t) ∈ U by rw [hq]; exact ht t⟩

variable [∀ b, Nonempty (F b)]

/-- The projection of an arc-connected subspace is arc connected. -/
theorem arcConnected_image {U : Set (Replacement F)} (hu : ArcConnectedSpace U) :
    ArcConnectedSpace ↥(base '' U) := by
  apply (arcs_iff _).mpr
  rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ hn
  obtain ⟨p, hp, ht⟩ := (arcs_iff _).mp hu _ hx _ hy (fun h ↦ hn (congrArg base h))
  have he := embedding_projection hp (a := 0) (b := 1)
    (by rwa [p.source, p.target])
  exact ⟨p.map continuous_base, he, fun t ↦ mem_image_of_mem _ (ht t)⟩

/-- Arc connectedness is equivalent to arc connectedness of the base and every fibre. -/
theorem arc_iff :
    ArcConnectedSpace (Replacement F) ↔ ArcConnectedSpace B ∧ ∀ b, ArcConnectedSpace (F b) := by
  refine ⟨fun h ↦ ?_, fun h ↦ arcConnectedSpace h.1 h.2⟩
  have hu := arcs_univ_iff.mpr h
  constructor
  · have hi := arcConnected_image hu
    rw [image_univ, quotient_base.surjective.range_eq, arcs_univ_iff] at hi
    exact hi
  intro b
  have hi := arcConnected_trace hu b
  rw [preimage_univ, arcs_univ_iff] at hi
  exact hi

/-- Every local arc basis projects to a local arc basis on the base. -/
theorem local_arc_base (h : LocallyArcConnectedSpace (Replacement F)) :
    LocallyArcConnectedSpace B := by
  refine ⟨fun b U hu hx ↦ ?_⟩
  let x : Replacement F := mk b Classical.ofNonempty
  obtain ⟨V, hv, hy, hsub, ha⟩ := h.exists_open x _ (hu.preimage continuous_base) hx
  exact ⟨_, open_base _ hv, mem_image_of_mem base hy, image_subset_iff.mpr hsub,
    arcConnected_image ha⟩

omit [∀ b, Nonempty (F b)] in
/-- Trace an arc-connected neighbourhood on a fibre to obtain a local arc basis. -/
theorem local_arc_fibre (h : LocallyArcConnectedSpace (Replacement F)) (b : B) :
    LocallyArcConnectedSpace (F b) := by
  refine ⟨fun x U hu hx ↦ ?_⟩
  obtain ⟨V, hv, hy, hsub, ha⟩ := h.exists_open (mk b x) _ (extend_open hu)
    (Or.inl (mem_image_of_mem _ hx))
  refine ⟨_, hv.preimage (continuous_mk b), hy, ?_, arcConnected_trace ha b⟩
  intro y hz
  exact (embedding_mk b).injective.mem_set_image.mp ((hsub hz).resolve_right fun e ↦ e rfl)

/-- Local arc connectedness forces the whole fibres over a punctured
neighbourhood of each base point to be arc connected. -/
theorem nearby_arcs (h : LocallyArcConnectedSpace (Replacement F)) (b : B) :
    ∃ W : Set B, IsOpen W ∧ b ∈ W ∧ ∀ c ∈ W, c ≠ b → ArcConnectedSpace (F c) := by
  let x : Replacement F := mk b Classical.ofNonempty
  obtain ⟨V, hv, hx, -, ha⟩ := h.exists_open x _ isOpen_univ (mem_univ x)
  obtain ⟨W, hw, hb, hs⟩ := collar hv hx
  refine ⟨W, hw, hb, fun c hc hne ↦ ?_⟩
  have he : mk c ⁻¹' V = univ := eq_univ_of_forall fun t ↦ hs (mk c t) hc hne
  have ht := arcConnected_trace ha c
  rwa [he, arcs_univ_iff] at ht

/-- The exact local criterion includes arc connectedness of the fibres over
some punctured neighbourhood of each site. -/
theorem local_arc_iff :
    LocallyArcConnectedSpace (Replacement F) ↔ LocallyArcConnectedSpace B ∧
      (∀ b, LocallyArcConnectedSpace (F b)) ∧
      ∀ b, ∃ W : Set B, IsOpen W ∧ b ∈ W ∧ ∀ c ∈ W, c ≠ b → ArcConnectedSpace (F c) := by
  refine ⟨fun h ↦ ⟨local_arc_base h, local_arc_fibre h, nearby_arcs h⟩, ?_⟩
  rintro ⟨hb, hl, hf⟩
  refine ⟨?_⟩
  rintro ⟨a, x⟩ U hu hx
  obtain ⟨W, hw, ha, hs⟩ := collar hu hx
  obtain ⟨D, hd, had, hfd⟩ := hf a
  obtain ⟨V, hv, hvx, hvw, hv'⟩ := hb.exists_open a _ (hw.inter hd) ⟨ha, had⟩
  obtain ⟨T, ht, htx, htu, ht'⟩ := (hl a).exists_open x _ (hu.1 a) hx
  let P := base ⁻¹' V ∩ (mk a '' T ∪ base ⁻¹' {a}ᶜ : Set (Replacement F))
  refine ⟨P, (hv.preimage continuous_base).inter (extend_open ht),
    ⟨hvx, Or.inl (mem_image_of_mem _ htx)⟩, ?_, ?_⟩
  · rintro z ⟨hz, ⟨t, hm, rfl⟩ | hn⟩
    · exact htu hm
    · exact hs _ (hvw hz).1 hn
  refine arcConnected_of_traces (fun _ hz ↦ hz.1) hv' ?_
  intro b h
  by_cases e : b = a
  · subst b
    have he : mk a ⁻¹' P = T := by
      ext t
      simp [P, h]
    rw [he]
    exact ⟨⟨_, htx⟩, ht'⟩
  have he : mk b ⁻¹' P = univ := eq_univ_of_forall fun _ ↦ ⟨h, Or.inr e⟩
  rw [he]
  exact ⟨univ_nonempty, arcs_univ_iff.mpr (hfd b (hvw h).2 e)⟩

/-- With arc-connected fibres, only the local properties of the factors matter. -/
theorem local_arc_iff_of_arcs (hf : ∀ b, ArcConnectedSpace (F b)) :
    LocallyArcConnectedSpace (Replacement F) ↔ LocallyArcConnectedSpace B ∧
      ∀ b, LocallyArcConnectedSpace (F b) :=
  ⟨fun h ↦ ⟨local_arc_base h, local_arc_fibre h⟩,
    fun h ↦ locallyArcConnectedSpace h.1 hf h.2⟩

/-- The global arc criterion for a single prescribed fibre. -/
theorem arc_insert_iff (o : B) (outside : ∀ b, b ≠ o → Subsingleton (F b)) :
    ArcConnectedSpace (Replacement F) ↔ ArcConnectedSpace B ∧ ArcConnectedSpace (F o) := by
  rw [arc_iff]
  refine and_congr_right fun _ ↦ ⟨fun h ↦ h o, fun h b ↦ ?_⟩
  rcases eq_or_ne b o with rfl | hn
  · exact h
  · exact ⟨fun x y ne ↦ (ne ((outside b hn).elim x y)).elim⟩

/-- A single prescribed fibre needs only local arc connectedness. -/
theorem local_arc_insert_iff (o : B) (outside : ∀ b, b ≠ o → Subsingleton (F b)) :
    LocallyArcConnectedSpace (Replacement F) ↔ LocallyArcConnectedSpace B ∧
      LocallyArcConnectedSpace (F o) := by
  refine ⟨fun h ↦ ⟨local_arc_base h, local_arc_fibre h o⟩, ?_⟩
  rintro ⟨hb, hf⟩
  refine local_arc_iff.mpr ⟨hb, fun b ↦ ?_, fun b ↦ ?_⟩
  · rcases eq_or_ne b o with rfl | hn
    · exact hf
    · have := outside b hn
      infer_instance
  · have ha (c : B) (hc : c ≠ o) : ArcConnectedSpace (F c) :=
      ⟨fun x y ne ↦ (ne ((outside c hc).elim x y)).elim⟩
    rcases eq_or_ne b o with rfl | hn
    · exact ⟨univ, isOpen_univ, mem_univ _, fun c _ h ↦ ha c h⟩
    · exact ⟨{o}ᶜ, isOpen_compl_singleton, hn, fun c hc _ ↦ ha c hc⟩

end TopologyByExample.Pilot.Replacement
