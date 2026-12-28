/-
Copyright (c) 2026 Lucas Wiman, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
import Mathlib.Order.Prod.Lex.Basic

/-!
# A prescribed sequence of selection points

The formal TBE-OP-4720 asks for a selector forced to take the limiting value
whenever the closed set contains a prescribed sequence. Attach an ordinary
convergent sequence to the apex of Arens' space. The extra isolated points
permit a selector taking the apex at the whole space. The sequence of row
limits in the Arens subspace cannot force that value. Indeed the isolated
points in this subspace are countable and dense, yet no sequence of them
converges to the apex.

In the terminology of Gutev, *Extension of hyperspace selections*, p. 27, the apex is
countably approachable via the extra sequence. Thus the counterexample concerns only the
formal statement. Gutev answers the question phrased in that terminology positively in
*Butterfly points and hyperspace selections*, arXiv:2401.14384, Corollary 1.3.

The auxiliary least-point selector adapts the ordering argument in Lucas Wiman's
solution of TBE-OP-2481 for the irregular lattice, written by Codex and Claude.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set TopologicalSpace Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.PrescribedSequence

private inductive X
  | apex
  | extra (n : ℕ)
  | node (n : ℕ)
  | leaf (n k : ℕ)

open X

private instance : TopologicalSpace X where
  IsOpen U := (apex ∈ U → ∀ᶠ n in atTop, node n ∈ U ∧ extra n ∈ U) ∧
    ∀ n, node n ∈ U → ∀ᶠ k in atTop, leaf n k ∈ U
  isOpen_univ := ⟨fun _ ↦ Eventually.of_forall fun _ ↦ ⟨trivial, trivial⟩,
    fun _ _ ↦ Eventually.of_forall fun _ ↦ trivial⟩
  isOpen_inter _ _ h k := by
    refine ⟨fun hx ↦ ?_, fun n hx ↦ (h.2 n hx.1).and (k.2 n hx.2)⟩
    filter_upwards [h.1 hx.1, k.1 hx.2] with n hn kn
    exact ⟨⟨hn.1, kn.1⟩, hn.2, kn.2⟩
  isOpen_sUnion _ h := by
    constructor
    · rintro ⟨U, hu, hx⟩
      exact ((h U hu).1 hx).mono fun _ hn ↦ ⟨⟨U, hu, hn.1⟩, U, hu, hn.2⟩
    · rintro n ⟨U, hu, hx⟩
      exact ((h U hu).2 n hx).mono fun _ hk ↦ ⟨U, hu, hk⟩

private theorem isolated (n k : ℕ) :
    IsOpen ({extra n} : Set X) ∧ IsOpen ({leaf n k} : Set X) := by
  constructor <;> constructor <;> simp

private def row (n : ℕ) : Set X := insert (node n) (range (leaf n))

private theorem row_clopen (n : ℕ) : IsClopen (row n) := by
  refine ⟨isOpen_compl_iff.mp ⟨fun _ ↦ ?_, fun i hi ↦ ?_⟩, ⟨?_, ?_⟩⟩
  · filter_upwards [eventually_gt_atTop n] with i hi
    simp [row, hi.ne']
  · exact Eventually.of_forall fun k ↦ by simp_all [row, ne_comm]
  · simp [row]
  · intro i hi
    have he : i = n := by simpa [row] using hi
    subst i
    exact Eventually.of_forall fun k ↦ Or.inr ⟨k, rfl⟩

private theorem extra_clopen (n : ℕ) : IsClopen ({extra n} : Set X) := by
  refine ⟨isOpen_compl_iff.mp ⟨fun _ ↦ ?_, fun i _ ↦ ?_⟩, (isolated n 0).1⟩
  · filter_upwards [eventually_gt_atTop n] with i hi
    simp [hi.ne']
  · exact Eventually.of_forall fun _ ↦ by simp

private theorem leaf_clopen (n k : ℕ) : IsClopen ({leaf n k} : Set X) := by
  refine ⟨isOpen_compl_iff.mp ⟨fun _ ↦ ?_, fun i _ ↦ ?_⟩, (isolated n k).2⟩
  · exact Eventually.of_forall fun _ ↦ by simp
  · filter_upwards [eventually_gt_atTop k] with j hj
    simp [hj.ne']

private instance : T2Space X := by
  constructor
  intro p q hpq
  by_contra h
  have agree (U : Set X) (hu : IsClopen U) : p ∈ U ↔ q ∈ U := by
    refine ⟨fun hp ↦ ?_, fun hq ↦ ?_⟩
    · by_contra hq
      exact h ⟨U, Uᶜ, hu.isOpen, hu.compl.isOpen, hp, hq, disjoint_compl_right⟩
    · by_contra hp
      exact h ⟨Uᶜ, U, hu.compl.isOpen, hu.isOpen, hp, hq, disjoint_compl_left⟩
  have ext (r u : X) (he : ∀ U : Set X, IsClopen U → (r ∈ U ↔ u ∈ U)) :
      r ≠ apex → r = u := by
    intro hr
    cases r with
    | apex => exact (hr rfl).elim
    | extra n => exact ((he _ (extra_clopen n)).mp rfl).symm
    | leaf n k => exact ((he _ (leaf_clopen n k)).mp rfl).symm
    | node n =>
      rcases (he _ (row_clopen n)).mp (Or.inl rfl) with h | ⟨k, rfl⟩
      · exact h.symm
      · have := (he _ (leaf_clopen n k)).mpr rfl
        simp at this
  by_cases hp : p = apex
  · exact hpq (ext q p (fun U hu ↦ (agree U hu).symm)
      (fun hq ↦ hpq (hp.trans hq.symm))).symm
  exact hpq (ext p q agree hp)

private theorem pi_base : ∀ U : Set X, IsOpen U → U.Nonempty →
    ∃ V : Set X, IsClopen V ∧ V.Nonempty ∧ V ⊆ U := by
  rintro U ho ⟨x, hx⟩
  cases x with
  | apex =>
    obtain ⟨n, _, hn⟩ := (ho.1 hx).exists
    exact ⟨_, extra_clopen n, singleton_nonempty _, singleton_subset_iff.mpr hn⟩
  | node n =>
    obtain ⟨k, hk⟩ := (ho.2 n hx).exists
    exact ⟨_, leaf_clopen n k, singleton_nonempty _, singleton_subset_iff.mpr hk⟩
  | extra n => exact ⟨_, extra_clopen n, singleton_nonempty _, singleton_subset_iff.mpr hx⟩
  | leaf n k => exact ⟨_, leaf_clopen n k, singleton_nonempty _, singleton_subset_iff.mpr hx⟩

private theorem node_tendsto : Tendsto node atTop (𝓝 apex) :=
  tendsto_nhds.mpr fun _ ho h ↦ (ho.1 h).mono fun _ hn ↦ hn.1

private theorem extra_tendsto : Tendsto extra atTop (𝓝 apex) :=
  tendsto_nhds.mpr fun _ ho h ↦ (ho.1 h).mono fun _ hn ↦ hn.2

private abbrev Hyp := VietorisHyperspace X

private theorem hit {U : Set X} (ho : IsOpen U) :
    IsOpen {F : Hyp | (F.val ∩ U).Nonempty} := GenerateOpen.basic _ (.inr ⟨U, ho, rfl⟩)

private theorem upper {U : Set X} (ho : IsOpen U) :
    IsOpen {F : Hyp | F.val ⊆ U} := GenerateOpen.basic _ (.inl ⟨U, ho, rfl⟩)

private theorem hit_clopen {U : Set X} (h : IsClopen U) :
    IsClopen {F : Hyp | (F.val ∩ U).Nonempty} := by
  refine ⟨isOpen_compl_iff.mp ?_, hit h.isOpen⟩
  have he : {F : Hyp | (F.val ∩ U).Nonempty}ᶜ = {F : Hyp | F.val ⊆ Uᶜ} := by
    ext F
    exact ⟨fun hn p hp hu ↦ hn ⟨p, hp, hu⟩, fun hn ⟨p, hp, hu⟩ ↦ hn hp hu⟩
  rw [he]
  exact upper h.compl.isOpen

/-- The first row met, with the isolated leaves preceding their node. -/
private def position : X → WithTop (ℕ ×ₗ WithTop ℕ)
  | apex => ⊤
  | extra n => ↑(toLex (n, (0 : WithTop ℕ)))
  | leaf n k => ↑(toLex (n, ((k + 1 : ℕ) : WithTop ℕ)))
  | node n => ↑(toLex (n, (⊤ : WithTop ℕ)))

private theorem pos_inj : Function.Injective position := by
  intro x y h
  cases x <;> cases y <;> simp_all [position]
  all_goals have hh := h.2.symm; simp at hh

private theorem initial (p : X) : IsClopen {z | position z ≤ position p} := by
  have block (n : ℕ) : IsClopen (⋃ i ∈ Finset.range n, row i ∪ {extra i}) :=
    isClopen_biUnion_finset fun i _ ↦ (row_clopen i).union (extra_clopen i)
  cases p with
  | apex =>
    simp [position, isClopen_univ]
  | node n =>
    convert block (n + 1) using 1
    ext q
    cases q <;> simp [row, position, Prod.Lex.toLex_le_toLex] <;> omega
  | extra n =>
    convert (block n).union (extra_clopen n) using 1
    ext q
    cases q <;> simp [row, position, Prod.Lex.toLex_le_toLex]
    omega
  | leaf n k =>
    have h := isClopen_biUnion_finset (s := Finset.range (k + 1)) fun j _ ↦ leaf_clopen n j
    convert ((block n).union (extra_clopen n)).union h using 1
    ext q
    cases q <;> simp [row, position, Prod.Lex.toLex_le_toLex]
    omega

private theorem fallback : ∃ f : Hyp → X, Continuous f ∧ ∀ F, f F ∈ F.val := by
  have hw := InvImage.wf position wellFounded_lt
  let f (F : Hyp) := hw.min F.val F.property.2
  have hf (F : Hyp) : f F ∈ F.val := hw.min_mem _ _
  have hm (F : Hyp) (x : X) (hx : x ∈ F.val) : position (f F) ≤ position x :=
    le_of_not_gt (hw.not_lt_min _ hx)
  refine ⟨f, continuous_def.mpr ?_, hf⟩
  intro U ho
  apply isOpen_iff_mem_nhds.mpr
  intro F hF
  let C := {z | position z ≤ position (f F)}
  have hc : IsClopen C := initial (f F)
  have hsub : F.val ⊆ U ∪ Cᶜ := by
    intro x hx
    rcases (hm F x hx).eq_or_lt with he | h
    · exact Or.inl (pos_inj he ▸ hF)
    exact Or.inr h.not_ge
  refine mem_of_superset ((upper (ho.union hc.compl.isOpen)).inter
    (hit hc.isOpen) |>.mem_nhds ⟨hsub, f F, hf F, le_refl (position (f F))⟩) ?_
  rintro K ⟨hK, y, hy, hyc⟩
  exact (hK (hf K)).resolve_right (not_not.mpr ((hm K y hy).trans hyc))

private theorem test (n : ℕ) : IsClopen {F : Hyp | extra n ∈ F.val} := by
  simpa using hit_clopen (extra_clopen n)

private theorem keep {F : Hyp} {n : ℕ} (h : ∀ i < n, extra i ∈ F.val) :
    ∀ᶠ G in 𝓝 F, ∀ i < n, extra i ∈ G.val := by
  have h' : ∀ᶠ G in 𝓝 F, ∀ i : Fin n, extra i ∈ G.val :=
    eventually_all.mpr fun i ↦ (test i).isOpen.mem_nhds (h i i.isLt)
  exact h'.mono fun _ h i hi ↦ h ⟨i, hi⟩

/-- A first gap in the extra sequence lets us select the point just before the gap.
If the entire sequence is present, select its limit. -/
private theorem select_apex :
    ∃ f : Hyp → X, Continuous f ∧ (∀ F, f F ∈ F.val) ∧
      ∀ h : IsClosed (univ : Set X) ∧ (univ : Set X).Nonempty, f ⟨univ, h⟩ = apex := by
  classical
  obtain ⟨f, hf, hmem⟩ := fallback
  let P (F : Hyp) (n : ℕ) := extra n ∉ F.val
  let part (F : Hyp) : ℕ → X := fun n ↦ Nat.casesOn n (f F) extra
  let g (F : Hyp) := if h : ∃ n, P F n then part F (Nat.find h) else apex
  refine ⟨g, continuous_def.mpr ?_, ?_, fun h ↦ ?_⟩
  · intro U hu
    apply isOpen_iff_mem_nhds.mpr
    intro F hF
    change g F ∈ U at hF
    change ∀ᶠ G in 𝓝 F, g G ∈ U
    by_cases h : ∃ n, P F n
    · let n := Nat.find h
      have miss : extra n ∉ F.val := Nat.find_spec h
      have fixed : ∀ᶠ G in 𝓝 F, g G = part G n := by
        have lower : ∀ i < n, extra i ∈ F.val := fun i hi ↦
          not_not.mp (Nat.find_min h hi)
        filter_upwards [keep lower, (test n).compl.isOpen.mem_nhds miss] with G hg hgn
        have h' : ∃ j, P G j := ⟨n, hgn⟩
        exact (dite_eq_left h').trans (congrArg (part G)
          ((Nat.find_eq_iff h').mpr ⟨hgn, fun i hi ↦ not_not.mpr (hg i hi)⟩))
      have hpart : Continuous fun G ↦ part G n := by
        cases n with
        | zero => exact hf
        | succ i => exact continuous_const
      rw [fixed.self_of_nhds] at hF
      exact (fixed.and ((hu.preimage hpart).eventually_mem hF)).mono
        fun G hG ↦ hG.1.symm ▸ hG.2
    · have hap : apex ∈ U := by simpa [g, h] using hF
      obtain ⟨n, hn⟩ := eventually_atTop.mp (extra_tendsto.eventually (hu.eventually_mem hap))
      have lower : ∀ i < n + 1, extra i ∈ F.val := fun i _ ↦
        by_contra fun hi ↦ h ⟨i, hi⟩
      filter_upwards [keep lower] with G hg
      unfold g
      split
      next h' =>
        have hlt : n < Nat.find h' := by
          by_contra! hle
          exact Nat.find_spec h' (hg _ (Nat.lt_succ_of_le hle))
        cases he : Nat.find h' with
        | zero => omega
        | succ k => exact hn k (by omega)
      next => exact hap
  · intro F
    unfold g
    split
    next h =>
      cases he : Nat.find h with
      | zero => exact hmem F
      | succ k => exact not_not.mp (Nat.find_min h (show k < Nat.find h by omega))
    next h =>
      exact F.property.1.mem_of_tendsto extra_tendsto
        (Eventually.of_forall fun n ↦ by_contra fun hn ↦ h ⟨n, hn⟩)
  · simp [g, P]

/-- Every row is eventually left behind, so one can shrink each row independently
to omit the entire sequence. -/
private theorem no_leaves (u : ℕ → X) (h : ∀ m, ∃ n k, u m = leaf n k) :
    ¬ Tendsto u atTop (𝓝 apex) := by
  intro ht
  choose i j he using h
  have ho : IsOpen (range u)ᶜ := by
    refine ⟨fun _ ↦ Eventually.of_forall fun n ↦ ?_, fun n _ ↦ ?_⟩
    · constructor <;> rintro ⟨m, hm⟩ <;> simp [he] at hm
    have hrow : ∀ᶠ m in atTop, u m ∉ row n :=
      ht.eventually ((row_clopen n).compl.isOpen.eventually_mem (by simp [row]))
    obtain ⟨M, hm⟩ := eventually_atTop.mp hrow
    filter_upwards [eventually_gt_atTop ((Finset.range M).sup j)] with k hk
    rintro ⟨m, hh⟩
    have hlt : m < M := lt_of_not_ge fun hge ↦ hm m hge
      (Or.inr ⟨k, hh.symm⟩)
    have heq : j m = k := (leaf.inj ((he m).symm.trans hh)).2
    exact hk.not_ge (heq ▸ Finset.le_sup (f := j) (Finset.mem_range.mpr hlt))
  have htip : apex ∈ (range u)ᶜ := by
    rintro ⟨m, hm⟩
    simp [he] at hm
  obtain ⟨m, hm⟩ := (ht.eventually (ho.eventually_mem htip)).exists
  exact hm (mem_range_self m)

/-- No selector can choose the apex on every closed set containing all row limits. -/
private theorem obstruction (g : Hyp → X) (hg : Continuous g) (hsel : ∀ F, g F ∈ F.val)
    (hnode : ∀ F : Hyp, range node ⊆ F.val → g F = apex) : False := by
  let a (m : ℕ) := leaf (Nat.unpair m).1 (Nat.unpair m).2
  let F (m : ℕ) : Hyp :=
    ⟨a '' Iic m, ((finite_Iic m).image a).isClosed, nonempty_Iic.image a⟩
  let K : Hyp := ⟨closure (range a), isClosed_closure, (range_nonempty _).closure⟩
  have hk : range node ⊆ K.val := by
    rintro _ ⟨n, rfl⟩
    refine mem_closure_iff.mpr fun U ho hu ↦ ?_
    obtain ⟨k, hk⟩ := (ho.2 n hu).exists
    exact ⟨leaf n k, hk, Nat.pair n k, by simp [a]⟩
  have ht : Tendsto F atTop (𝓝 K) := by
    refine tendsto_nhds_generateFrom_iff.mpr ?_
    rintro _ (⟨U, _, rfl⟩ | ⟨U, ho, rfl⟩) hU
    · refine mem_of_superset univ_mem fun m _ ↦ ?_
      rintro _ ⟨l, _, rfl⟩
      exact hU (subset_closure (mem_range_self l))
    · obtain ⟨x, hx, hu⟩ := hU
      obtain ⟨_, h, m, rfl⟩ := mem_closure_iff.mp hx U ho hu
      exact mem_of_superset (Ici_mem_atTop m) fun l hl ↦ ⟨a m, ⟨m, hl, rfl⟩, h⟩
  have h := (hg.tendsto K).comp ht
  rw [hnode K hk] at h
  refine no_leaves (g ∘ F) ?_ h
  intro m
  obtain ⟨k, _, he⟩ := hsel (F m)
  exact ⟨_, _, he.symm⟩

/-- The selector conclusion for a prescribed convergent sequence in TBE-OP-4720 fails. -/
public theorem not_op4720 :
    ¬ RecentProgress3Part2.GutevClopenPiBaseSelectedLimitCountablyApproachable := by
  intro h
  have hp : ∃ P : Set (Set X), (∀ U ∈ P, IsClopen U ∧ U.Nonempty) ∧
      ∀ V : Set X, IsOpen V → V.Nonempty → ∃ U ∈ P, U ⊆ V := by
    refine ⟨{U | IsClopen U ∧ U.Nonempty}, fun _ h ↦ h, fun V ho hn ↦ ?_⟩
    obtain ⟨U, hu, hne, hs⟩ := pi_base V ho hn
    exact ⟨U, ⟨hu, hne⟩, hs⟩
  obtain ⟨g, hg, hs, hv⟩ :=
    h X apex node inferInstance hp (by simp) node_tendsto select_apex
  exact obstruction g hg hs hv

end TopologyByExample.OpenProblems.Resolved.PrescribedSequence
