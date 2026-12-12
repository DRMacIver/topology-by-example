/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.PseudoArcExtension.Patch
public import TopologyByExample.Theorems.PlaneChains
import all TopologyByExample.Theorems.PolishSpacesPseudoArc

/-!
# Matching chains along two prescribed subcontinua

The first endpoint is a marked point of the distinguished subcontinuum.
The other lies outside the marked point's composant in the ambient space.
At each refinement we prescribe the trace of every link on the target
subcontinuum by transporting the source trace along the given homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace TopologyByExample.OpenProblems.Solutions.PseudoArcExtension

open Set Topology TopologicalSpace PolishSpaces PseudoArcChains

noncomputable section

variable {X : Type*} [MetricSpace X] [CompactSpace X] [ConnectedSpace X] [Nontrivial X]

/-- A compact subspace belongs only to the first link of an initial covering chain,
and the exterior point belongs only to the last link. -/
private theorem initial_chain {X : Type*} [MetricSpace X] [ConnectedSpace X]
    {K : Set X} (hk : IsCompact K) (hne : K.Nonempty) {q : X} (hq : q ∉ K) :
    ∃ C : TautCoverChain X, C.length = 2 ∧
      (∀ s : Fin C.length, ∀ p ∈ K, p ∈ C.link s ↔ s.val = 0) ∧
      (∀ s : Fin C.length, q ∈ C.link s → s.val = C.length - 1) := by
  let A : Set X := {q}ᶜ
  let B : Set X := Kᶜ
  have ha : IsOpen A := isClosed_singleton.isOpen_compl
  have hb : IsOpen B := hk.isClosed.isOpen_compl
  have hKA : K ⊆ A := fun p hp hpq ↦ hq (mem_singleton_iff.mp hpq ▸ hp)
  have hab : A ∪ B = univ := by
    apply eq_univ_of_forall
    intro p
    by_cases hp : p ∈ K
    · exact Or.inl (hKA hp)
    · exact Or.inr hp
  obtain ⟨x, hxA, hxB⟩ := nonempty_inter ha hb hab (hne.mono hKA) ⟨q, hq⟩
  let link (s : Fin 2) : Set X := if s.val = 0 then A else B
  have hx (s : Fin 2) : x ∈ link s := by
    unfold link
    split <;> assumption
  have hadj (s t : Fin 2) : s.val ≤ t.val + 1 ∧ t.val ≤ s.val + 1 := by
    have hs := s.isLt
    have ht := t.isLt
    omega
  let C : TautCoverChain X :=
    { length := 2
      length_pos := by decide
      link := link
      isOpen_link := fun s ↦ by unfold link; split <;> assumption
      inter_nonempty := fun s t ↦ ⟨fun _ ↦ hadj s t, fun _ ↦ ⟨x, hx s, hx t⟩⟩
      cover := by
        intro p _
        change p ∈ ⋃ s, link s
        by_cases hp : p ∈ K
        · exact mem_iUnion.mpr ⟨0, by simpa [link] using hKA hp⟩
        · exact mem_iUnion.mpr ⟨1, by simpa [link, B] using hp⟩
      taut := fun s t _ ↦ hadj s t }
  refine ⟨C, rfl, ?_, ?_⟩
  · intro s p hp
    change p ∈ link s ↔ _
    by_cases hs : s.val = 0
    · simpa only [link, ite_eq_left hs, hs, iff_true] using hKA hp
    · simpa only [link, ite_eq_right hs, B, mem_compl_iff, hs, iff_false] using not_not_intro hp
  · intro s hs
    change q ∈ link s at hs
    have hs0 : s.val ≠ 0 := by
      intro h
      have hqA : q ∈ A := by simpa only [link, ite_eq_left h] using hs
      exact hqA (mem_singleton q)
    change s.val = 2 - 1
    have hlt : s.val < 2 := s.isLt
    omega

/-- A proper subcontinuum with a distinguished point and an external endpoint. -/
private structure Marked (X : Type*) [MetricSpace X] where
  K : Set X
  compact : IsCompact K
  connected : IsPreconnected K
  proper : K ≠ univ
  p : K
  q : X
  outside : q ∉ composant (p : X)

omit [CompactSpace X] [ConnectedSpace X] [Nontrivial X] in
private theorem Marked.notMem (A : Marked X) : A.q ∉ A.K :=
  fun h ↦ A.outside ⟨A.K, A.compact, A.connected, A.proper, A.p.property, h⟩

/-- Opposite endpoints with exclusive membership in their links. -/
private structure Ends (A : Marked X) (C : TautCoverChain X) : Prop where
  left : ∀ i : Fin C.length, (A.p : X) ∈ C.link i → i.val = 0
  right : ∀ i : Fin C.length, A.q ∈ C.link i → i.val = C.length - 1

/-- Matching the restrictions exactly permits a new round of refinement in either direction. -/
private structure Matching (A B : Marked X) (e : A.K ≃ₜ B.K) where
  C : TautCoverChain X
  D : TautCoverChain X
  len : C.length = D.length
  two : 2 ≤ C.length
  source : Ends A C
  target : Ends B D
  trace : ∀ i : Fin C.length, ∀ x : A.K,
    (x : X) ∈ C.link i ↔ (e x : X) ∈ D.link (finCongr len i)

variable {A B : Marked X} {e : A.K ≃ₜ B.K}

private def Matching.flip (S : Matching A B e) : Matching B A e.symm where
  C := S.D
  D := S.C
  len := S.len.symm
  two := S.len ▸ S.two
  source := S.target
  target := S.source
  trace i y := by simpa using (S.trace (finCongr S.len.symm i) (e.symm y)).symm

/-- Both chains refine along the same map on the indices. -/
private def Refines (S T : Matching A B e) : Prop :=
  ∃ r : Fin T.C.length → Fin S.C.length,
    (∀ i, closure (T.C.link i) ⊆ S.C.link (r i)) ∧
    (∀ i, closure (T.D.link (finCongr T.len i)) ⊆ S.D.link (finCongr S.len (r i)))

omit [CompactSpace X] [ConnectedSpace X] [Nontrivial X] in
private theorem Refines.flip {S T : Matching A B e} (h : Refines S T) :
    Refines S.flip T.flip := by
  obtain ⟨r, hc, hd⟩ := h
  refine ⟨fun j ↦ finCongr S.len (r (finCongr T.len.symm j)), fun i ↦ ?_, fun i ↦ ?_⟩
  · change Fin T.D.length at i
    change closure (T.D.link i) ⊆ S.D.link (finCongr S.len (r (finCongr T.len.symm i)))
    simpa using hd (finCongr T.len.symm i)
  · change closure (T.C.link (finCongr T.len.symm i)) ⊆
      S.C.link (finCongr S.len.symm (finCongr S.len (r (finCongr T.len.symm i))))
    simpa using hc (finCongr T.len.symm i)

omit [CompactSpace X] [ConnectedSpace X] [Nontrivial X] in
private theorem Refines.trans {S T R : Matching A B e} (h : Refines S T) (g : Refines T R) :
    Refines S R := by
  obtain ⟨r, hc, hd⟩ := h
  obtain ⟨s, hc', hd'⟩ := g
  exact ⟨r ∘ s, fun i ↦ (hc' i).trans (subset_closure.trans (hc (s i))),
    fun i ↦ (hd' i).trans (subset_closure.trans (hd (s i)))⟩

omit [CompactSpace X] [ConnectedSpace X] [Nontrivial X] in
private theorem Refines.mesh {S T : Matching A B e} (h : Refines S T) {ε : ℝ}
    (hm : S.C.HasMesh ε) : T.C.HasMesh ε := by
  obtain ⟨r, hc, _⟩ := h
  exact fun i x hx y hy ↦ hm (r i) x (hc i (subset_closure hx)) y (hc i (subset_closure hy))

/-- Fine chains on the source determine endpoint-preserving walks. -/
private theorem fine_walk (hNest : HasNestedSubcontinua X)
    (hfine : ∀ ε > 0, ∃ C : TautCoverChain X, C.HasMesh ε)
    (S : Matching A B e) {ε : ℝ} (hε : 0 < ε) :
    ∃ C : TautCoverChain X, ∃ hC : 2 ≤ C.length, C.HasMesh ε ∧ Ends A C ∧
      ∃ r : Fin C.length → Fin S.C.length, IsWalk r ∧
        (∀ i, closure (C.link i) ⊆ S.C.link (r i)) ∧
        (r ⟨0, by omega⟩).val = 0 ∧
        (r ⟨C.length - 1, by omega⟩).val = S.C.length - 1 := by
  obtain ⟨δ, hδ, href⟩ := S.C.exists_fine_refinement_walk
  obtain ⟨C, hC, hm, hp, hq⟩ := endpoints_of_nested hNest hfine A.outside (lt_min hε hδ)
  obtain ⟨r, hw, hsub, _⟩ :=
    href C (fun i x hx y hy ↦ (hm i x hx y hy).trans_le (min_le_right _ _))
  refine ⟨C, hC, fun i x hx y hy ↦ (hm i x hx y hy).trans_le (min_le_left _ _),
    ⟨hp, hq⟩, r, hw, hsub, ?_, ?_⟩
  · obtain ⟨i, hi⟩ := C.exists_mem A.p
    rw [← show i = ⟨0, by omega⟩ from Fin.ext (hp i hi)]
    exact S.source.left _ (hsub i (subset_closure hi))
  · obtain ⟨i, hi⟩ := C.exists_mem A.q
    rw [← show i = ⟨C.length - 1, by omega⟩ from Fin.ext (hq i hi)]
    exact S.source.right _ (hsub i (subset_closure hi))

omit [CompactSpace X] [Nontrivial X] in
private theorem initial_matching (A B : Marked X) (e : A.K ≃ₜ B.K) :
    Nonempty (Matching A B e) := by
  obtain ⟨C, hc, hcp, hcq⟩ := initial_chain A.compact ⟨_, A.p.property⟩ A.notMem
  obtain ⟨D, hd, hdp, hdq⟩ := initial_chain B.compact ⟨_, B.p.property⟩ B.notMem
  refine ⟨C, D, hc.trans hd.symm, hc.ge,
    ⟨fun i ↦ (hcp i _ A.p.property).mp, hcq⟩, ⟨fun i ↦ (hdp i _ B.p.property).mp, hdq⟩, ?_⟩
  intro i x
  exact (hcp i _ x.property).trans (hdp (finCongr (hc.trans hd.symm) i) _ (e x).property).symm

/-- Realize the source refinement pattern on the target. Coordinates are reindexed
so the two fine chains can be compared without changing the pattern. -/
private theorem realize_walk (hNest : HasNestedSubcontinua X)
    (hfine : ∀ ε > 0, ∃ C : TautCoverChain X, C.HasMesh ε)
    (S : Matching A B e) {n : ℕ} (hn : 2 ≤ n) (r : Fin n → Fin S.C.length)
    (hw : IsWalk r) (hzero : (r ⟨0, by omega⟩).val = 0)
    (hlast : (r ⟨n - 1, by omega⟩).val = S.C.length - 1) :
    ∃ V : Fin n → Set X, (∀ i, IsOpen (V i)) ∧
      (∀ i, closure (V i) ⊆ S.D.link (finCongr S.len (r i))) ∧
      (∀ i j, (closure (V i) ∩ closure (V j)).Nonempty →
        i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1) ∧
      (∀ x, ∃ i, x ∈ V i) ∧ (B.p : X) ∈ V ⟨0, by omega⟩ ∧
      ∀ i, B.q ∈ V i → i.val = n - 1 := by
  have hchain : ∀ ε > 0, ∃ E : TautCoverChain X, E.HasMesh ε ∧
      (∀ i : Fin E.length, (B.p : X) ∈ E.link i → i.val = 0) ∧
      (∀ i : Fin E.length, B.q ∈ E.link i → i.val = E.length - 1) := by
    intro ε hε
    obtain ⟨E, _, hm, hp, hq⟩ := endpoints_of_nested hNest hfine B.outside hε
    exact ⟨E, hm, hp, hq⟩
  have hD : 2 ≤ S.D.length := S.len ▸ S.two
  let w := fun i ↦ finCongr S.len (r i)
  obtain ⟨D, hlen, hp, hq, hs⟩ := TautCoverChain.exists_pattern_realization hNest hchain
    (n - S.D.length) S.D hD S.target.left S.target.right hn w rfl hw hzero
      (by change (r _).val = S.D.length - 1; rw [hlast, S.len])
  let V := fun i ↦ D.link (finCongr hlen.symm i)
  have hcov : ∀ x, ∃ i, x ∈ V i := by
    intro x
    obtain ⟨i, hi⟩ := D.exists_mem x
    exact ⟨finCongr hlen i, by simpa [V] using hi⟩
  refine ⟨V, fun i ↦ D.isOpen_link _, fun i ↦ hs (finCongr hlen.symm i),
    fun i j h ↦ D.taut (finCongr hlen.symm i) (finCongr hlen.symm j) h, hcov, ?_, ?_⟩
  · obtain ⟨i, hi⟩ := hcov B.p
    exact (show i = ⟨0, by omega⟩ from Fin.ext (hp _ hi)) ▸ hi
  · intro i hi
    exact (hq (finCongr hlen.symm i) hi).trans (congrArg (· - 1) hlen)

/-- One refinement makes the source chain fine. On the target, patch the matching
trace into the realization of the refinement walk. Both chains start at the
distinguished point, so near it their first links can be used for the patch. -/
private theorem refine_source (hNest : HasNestedSubcontinua X)
    (hfine : ∀ ε > 0, ∃ C : TautCoverChain X, C.HasMesh ε)
    (he : e A.p = B.p) (S : Matching A B e) {ε : ℝ} (hε : 0 < ε) :
    ∃ T : Matching A B e, T.C.HasMesh ε ∧ Refines S T := by
  obtain ⟨C, hC, hm, hend, r, hw, hsub, hzero, hlast⟩ := fine_walk hNest hfine S hε
  obtain ⟨V, hvo, hvs, hvt, hv, hvp, hvq⟩ := realize_walk hNest hfine S hC r hw hzero hlast
  let f : B.K → X := fun y ↦ (e.symm y : X)
  have hf : Continuous f := continuous_subtypeVal.comp e.symm.continuous
  let F := fun i ↦ f ⁻¹' C.link i
  let D := fun i ↦ S.D.link (finCongr S.len (r i))
  have hcl (i : Fin C.length) : closure (F i) ⊆ f ⁻¹' closure (C.link i) :=
    closure_minimal (preimage_mono subset_closure) (isClosed_closure.preimage hf)
  have hFD : ∀ i, ∀ x ∈ closure (F i), (x : X) ∈ D i := by
    intro i x hx
    have h := (S.trace (r i) (e.symm x)).mp (hsub i (hcl i hx))
    rwa [e.apply_symm_apply x] at h
  have ht : ∀ i j, (closure (F i) ∩ closure (F j)).Nonempty →
      i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1 := by
    rintro i j ⟨x, hx, hy⟩
    exact C.taut i j ⟨f x, hcl i hx, hcl j hy⟩
  have hep : e.symm B.p = A.p := e.symm_apply_eq.mpr he.symm
  have hfp : B.p ∈ F ⟨0, C.length_pos⟩ := by
    obtain ⟨i, hi⟩ := C.exists_mem A.p
    change (e.symm B.p : X) ∈ C.link _
    rw [hep, ← show i = ⟨0, C.length_pos⟩ from Fin.ext (hend.left i hi)]
    exact hi
  obtain ⟨U, huo, htrace, hus, hut, hu, huq⟩ :=
    patch_trace hNest B.compact B.connected C.length_pos F D V
      (fun i ↦ (C.isOpen_link i).preimage hf) (fun i ↦ S.D.isOpen_link _)
      hFD ht (fun y ↦ C.exists_mem (f y)) hvo hvs hvt hv B.p B.q B.notMem hfp hvp
  have hp : ∀ i : Fin C.length, (B.p : X) ∈ U i → i.val = 0 := by
    intro i hi
    have hx : (e.symm B.p : X) ∈ C.link i := (htrace i B.p).mp hi
    exact hend.left _ (hep ▸ hx)
  have hq : ∀ i : Fin C.length, B.q ∈ U i → i.val = C.length - 1 :=
    fun i hi ↦ hvq i (huq i hi)
  let E : TautCoverChain X :=
    { length := C.length
      length_pos := C.length_pos
      link := U
      isOpen_link := huo
      inter_nonempty := consecutive_links U huo hu hut hp hq
      cover := fun x _ ↦ mem_iUnion.mpr (hu x)
      taut := hut }
  have htrace' : ∀ i : Fin C.length, ∀ x : A.K, (x : X) ∈ C.link i ↔ (e x : X) ∈ U i := by
    intro i x
    rw [htrace]
    change (x : X) ∈ C.link i ↔ (e.symm (e x) : X) ∈ C.link i
    rw [e.symm_apply_apply]
  exact ⟨⟨C, E, rfl, hC, hend, ⟨hp, hq⟩, htrace'⟩, hm, r, hsub, hus⟩

/-- Alternating the two directions produces a common refinement with both meshes small. -/
private theorem refine_both (hNest : HasNestedSubcontinua X)
    (hfine : ∀ ε > 0, ∃ C : TautCoverChain X, C.HasMesh ε)
    (he : e A.p = B.p) (S : Matching A B e) {ε : ℝ} (hε : 0 < ε) :
    ∃ T : Matching A B e, T.C.HasMesh ε ∧ T.D.HasMesh ε ∧ Refines S T := by
  obtain ⟨T, hm, hst⟩ := refine_source hNest hfine he S hε
  obtain ⟨R, hm', htr⟩ := refine_source hNest hfine (e.symm_apply_eq.mpr he.symm) T.flip hε
  exact ⟨R.flip, htr.flip.mesh hm, hm', hst.trans htr.flip⟩

/-- Refining in both directions produces a homeomorphism that respects all prescribed
pairs on the subcontinua and the two external endpoints. -/
private theorem extend_marked (hNest : HasNestedSubcontinua X)
    (hfine : ∀ ε > 0, ∃ C : TautCoverChain X, C.HasMesh ε) (he : e A.p = B.p) :
    ∃ h : X ≃ₜ X, (∀ x : A.K, h x = (e x : X)) ∧ h A.q = B.q := by
  let μ (m : ℕ) := 1 / (m + 1 : ℝ)
  have hμ (m : ℕ) : 0 < μ m := by dsimp [μ]; positivity
  choose next hm hn hr using fun (m : ℕ) (S : Matching A B e) ↦
    refine_both hNest hfine he S (hμ m)
  let base := Classical.choice (initial_matching A B e)
  let S : ℕ → Matching A B e := Nat.rec (next 0 base) (fun m ↦ next (m + 1))
  have hmesh (m : ℕ) : (S m).C.HasMesh (μ m) ∧ (S m).D.HasMesh (μ m) := by
    cases m with
    | zero => exact ⟨hm 0 base, hn 0 base⟩
    | succ m => exact ⟨hm (m + 1) (S m), hn (m + 1) (S m)⟩
  have hstep (m : ℕ) : Refines (S m) (S (m + 1)) := hr (m + 1) (S m)
  unfold Refines at hstep
  choose r hc hd using hstep
  obtain ⟨h, hmatch⟩ := matching_homeomorph (fun m ↦ (S m).C) (fun m ↦ (S m).D)
    (fun m ↦ (S m).len) (fun m ↦ (hmesh m).1) (fun m ↦ (hmesh m).2) r hc hd
  refine ⟨h, fun x ↦ hmatch x (e x) ?_, hmatch A.q B.q ?_⟩
  · intro m
    obtain ⟨i, hi⟩ := (S m).C.exists_mem x
    exact ⟨i, hi, ((S m).trace i x).mp hi⟩
  · intro m
    obtain ⟨i, hi⟩ := (S m).C.exists_mem A.q
    obtain ⟨j, hj⟩ := (S m).D.exists_mem B.q
    have heq : finCongr (S m).len i = j := Fin.ext (by
      change i.val = j.val
      rw [(S m).source.right i hi, (S m).target.right j hj, (S m).len])
    exact ⟨i, hi, heq ▸ hj⟩

/-- Arbitrarily fine finite covering chains with disjoint closures for
nonconsecutive links. -/
@[expose] public def FineChains (X : Type*) [MetricSpace X] : Prop :=
  ∀ ε > 0, ∃ C : OpenChain X, (univ : Set X) ⊆ C.support ∧
    (∀ i j, (closure (C.link i) ∩ closure (C.link j)).Nonempty →
      i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1) ∧ C.HasMesh ε

/-- Suppose a metric continuum admits arbitrarily fine taut covering chains and any
two intersecting subcontinua are nested. A prescribed homeomorphism between proper
subcontinua extends to the whole space. One more point can be matched outside the
corresponding composants. -/
public theorem extend_with_endpoint (hNest : HasNestedSubcontinua X) (hf : FineChains X)
    {K L : Set X} (hk : IsCompact K) (hkc : IsPreconnected K) (hkp : K ≠ univ)
    (hl : IsCompact L) (hlc : IsPreconnected L) (hlp : L ≠ univ)
    (e : K ≃ₜ L) (p : K) {q q' : X}
    (hq : q ∉ composant (p : X)) (hq' : q' ∉ composant (e p : X)) :
    ∃ h : X ≃ₜ X, (∀ x : K, h x = (e x : X)) ∧ h q = q' := by
  let A : Marked X := ⟨K, hk, hkc, hkp, p, q, hq⟩
  let B : Marked X := ⟨L, hl, hlc, hlp, e p, q', hq'⟩
  have hfine : ∀ ε > 0, ∃ C : TautCoverChain X, C.HasMesh ε := by
    intro ε hε
    obtain ⟨C, hc, ht, hm⟩ := hf ε hε
    exact ⟨⟨C, hc, ht⟩, hm⟩
  exact extend_marked (A := A) (B := B) (e := e) hNest hfine rfl

end

end TopologyByExample.OpenProblems.Solutions.PseudoArcExtension
