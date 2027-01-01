/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuasiDefs

/-!
# Transferring convergent strong Choquet strategies

Simulating a play in an ambient space preserves convergence on the
intersection of a closed set with a countable intersection of open sets.
Convergence also passes to binary products and topological sums.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology Set Filter TopologicalSpace Function

namespace TopologyByExample.ConvergentlyStronglyChoquetSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

section Simulation

variable (f : X → Y) (O : ℕ → Set Y)
  (V : (n : ℕ) → (Fin n → Y × Set Y) → Y × Set Y → Set Y)

private def previous : (n : ℕ) → (Fin n → Y × Set Y) → Set Y
  | 0, _ => univ
  | n + 1, t => V n (t ∘ Fin.castSucc) (t (Fin.last n))

private def move (n : ℕ) (t : Fin n → Y × Set Y) (p : X × Set X) : Y × Set Y :=
  (f p.1, {y | ∀ x, f x = y → x ∈ p.2} ∩ O n ∩ previous V n t)

private def history : (n : ℕ) → (Fin n → X × Set X) → Fin n → Y × Set Y
  | 0, _ => Fin.elim0
  | n + 1, t => Fin.snoc (α := fun _ ↦ Y × Set Y) (history n (t ∘ Fin.castSucc))
      (move f O V n (history n (t ∘ Fin.castSucc)) (t (Fin.last n)))

private def past {A : Type*} (p : ℕ → A) (n : ℕ) : Fin n → A := fun i ↦ p i

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem past_history (p : ℕ → X × Set X) (n : ℕ) :
    history f O V n (past p n) =
      past (fun j ↦ move f O V j (history f O V j (past p j)) (p j)) n := by
  induction n with
  | zero => exact funext fun j ↦ j.elim0
  | succ n ih =>
    have hc : past p (n + 1) ∘ Fin.castSucc = past p n := rfl
    funext j
    refine Fin.lastCases ?_ (fun i ↦ ?_) j
    · simp only [history, Fin.snoc_last, hc]
      rfl
    · simp only [history, Fin.snoc_castSucc, hc]
      rw [ih]
      rfl

end Simulation

/-- Restrict the ambient game to a closed set intersected with a Gδ set.
The hypotheses also allow topologically indistinguishable copies of each point. -/
theorem of_inducing (h : ConvergentlyStronglyChoquetSpace Y) {f : X → Y}
    (hf : IsInducing f) {F G : Set Y} (hF : IsClosed F) (hG : IsGδ G)
    (he : range f = F ∩ G) : ConvergentlyStronglyChoquetSpace X := by
  classical
  obtain ⟨O, ho, heq⟩ := isGδ_iff_eq_iInter_nat.mp hG
  rw [heq] at he
  have hfg (x) : f x ∈ F ∩ ⋂ i, O i := he ▸ mem_range_self x
  obtain ⟨V, hv, hw⟩ := h
  let R (n : ℕ) (t : Fin n → X × Set X) (p : X × Set X) :=
    f ⁻¹' interior (V n (history f O V n t) (move f O V n (history f O V n t) p))
  have hm (n) (t : Fin n → X × Set X) (p : X × Set X) (hp : p.2 ∈ 𝓝 p.1)
      (hr : previous V n (history f O V n t) ∈ 𝓝 (f p.1)) :
      (move f O V n (history f O V n t) p).2 ∈ 𝓝 (f p.1) := by
    refine inter_mem (inter_mem ?_ ((ho n).mem_nhds (mem_iInter.mp (hfg p.1).2 n))) hr
    rw [hf.nhds_eq_comap] at hp
    obtain ⟨W, hW, hsub⟩ := mem_comap.mp hp
    exact mem_of_superset hW fun _ hy x hx ↦ hsub (show f x ∈ W from hx.symm ▸ hy)
  refine ⟨fun n t p ↦ if previous V n (history f O V n t) ∈ 𝓝 (f p.1) then R n t p else p.2,
    fun n t p hp ↦ ?_, fun p hp hn ↦ ?_⟩
  · beta_reduce
    split_ifs with hr
    · obtain ⟨h₁, h₂⟩ := hv n (history f O V n t) (move f O V n (history f O V n t) p)
        (hm n t p hp hr)
      exact ⟨hf.continuous.continuousAt.preimage_mem_nhds (interior_mem_nhds.mpr h₁),
        fun x hx ↦ (h₂ (interior_subset hx)).1.1 x rfl⟩
    exact ⟨hp, Subset.rfl⟩
  let q (n : ℕ) := move f O V n (history f O V n (past p n)) (p n)
  have hq (n) : history f O V n (past p n) = past q n := past_history f O V p n
  have hr (n) : previous V n (history f O V n (past p n)) ∈ 𝓝 (f (p n).1) := by
    induction n with
    | zero => exact univ_mem
    | succ n ih =>
      have hx := hn n (mem_of_mem_nhds (hp (n + 1)))
      change _ ∈ if previous V n (history f O V n (past p n)) ∈ 𝓝 (f (p n).1)
        then R n (past p n) (p n) else (p n).2 at hx
      rw [ite_eq_left ih] at hx
      have hx' : f (p (n + 1)).1 ∈ interior (V n (history f O V n (past p n)) (q n)) := hx
      rw [hq] at hx' ⊢
      exact mem_interior_iff_mem_nhds.mp hx'
  have hm' (n) : (q n).2 ∈ 𝓝 (q n).1 := hm n _ _ (hp n) (hr n)
  obtain ⟨y, hy, hb⟩ := hw q hm' fun n y hy ↦ by
    have : y ∈ previous V (n + 1) (history f O V (n + 1) (past p (n + 1))) := hy.2
    rw [hq] at this
    exact this
  have hyF : y ∈ F := by
    rw [← hF.closure_eq]
    refine mem_closure_iff_nhds.mpr fun W hW ↦ ?_
    obtain ⟨n, hn⟩ := hb W hW
    exact ⟨_, hn (mem_of_mem_nhds (hm' n)), (hfg _).1⟩
  obtain ⟨x, rfl⟩ : y ∈ range f := he.symm ▸ ⟨hyF, mem_iInter.mpr fun n ↦ (hy n).1.2⟩
  refine ⟨x, fun n ↦ (hy n).1.1 x rfl, fun U hU ↦ ?_⟩
  rw [hf.nhds_eq_comap] at hU
  obtain ⟨W, hW, hw'⟩ := mem_comap.mp hU
  obtain ⟨n, hn'⟩ := hb W hW
  refine ⟨n + 1, fun z hz ↦ hw' ?_⟩
  have hh := hn n hz
  change z ∈ if previous V n (history f O V n (past p n)) ∈ 𝓝 (f (p n).1)
    then R n (past p n) (p n) else (p n).2 at hh
  rw [ite_eq_left (hr n)] at hh
  exact hn' ((hv _ _ _ (hm n _ _ (hp n) (hr n))).2 (interior_subset hh))

/-- Closed embeddings reflect the property. -/
theorem of_closedEmbedding (h : ConvergentlyStronglyChoquetSpace Y) {f : X → Y}
    (hf : IsClosedEmbedding f) : ConvergentlyStronglyChoquetSpace X :=
  h.of_inducing hf.isInducing hf.isClosed_range isOpen_univ.isGδ (inter_univ _).symm

/-- Open embeddings reflect the property. -/
theorem of_openEmbedding (h : ConvergentlyStronglyChoquetSpace Y) {f : X → Y}
    (hf : IsOpenEmbedding f) : ConvergentlyStronglyChoquetSpace X :=
  h.of_inducing hf.isInducing isClosed_univ hf.isOpen_range.isGδ (univ_inter _).symm

/-- Closed subspaces inherit convergent strategies. -/
theorem isClosed (h : ConvergentlyStronglyChoquetSpace X) {S : Set X} (hs : IsClosed S) :
    ConvergentlyStronglyChoquetSpace S :=
  h.of_closedEmbedding (IsClosedEmbedding.subtypeVal hs)

/-- Countable intersections of open sets inherit convergent strategies. -/
theorem isGδ (h : ConvergentlyStronglyChoquetSpace X) {S : Set X} (hs : IsGδ S) :
    ConvergentlyStronglyChoquetSpace S :=
  h.of_inducing IsInducing.subtypeVal isClosed_univ hs (by simp)

/-- Transport the game along a homeomorphism. -/
theorem invariant (e : X ≃ₜ Y) :
    ConvergentlyStronglyChoquetSpace X ↔ ConvergentlyStronglyChoquetSpace Y :=
  ⟨fun h ↦ h.of_openEmbedding e.symm.isOpenEmbedding, fun h ↦ h.of_openEmbedding e.isOpenEmbedding⟩

/-- Refine each move to a rectangle and follow both strategies in parallel. -/
theorem prod (h : ConvergentlyStronglyChoquetSpace X) (k : ConvergentlyStronglyChoquetSpace Y) :
    ConvergentlyStronglyChoquetSpace (X × Y) := by
  obtain ⟨U, hu, hw⟩ := h
  obtain ⟨V, hv, hz⟩ := k
  have he (p : (X × Y) × Set (X × Y)) : ∃ A B, p.2 ∈ 𝓝 p.1 →
      A ∈ 𝓝 p.1.1 ∧ B ∈ 𝓝 p.1.2 ∧ A ×ˢ B ⊆ p.2 := by
    by_cases hp : p.2 ∈ 𝓝 p.1
    · rw [nhds_prod_eq] at hp
      obtain ⟨A, ha, B, hb, hs⟩ := mem_prod_iff.mp hp
      exact ⟨A, B, fun _ ↦ ⟨ha, hb, hs⟩⟩
    · exact ⟨∅, ∅, fun h ↦ (hp h).elim⟩
  choose A B hab using he
  let f (p : (X × Y) × Set (X × Y)) := (p.1.1, A p)
  let g (p : (X × Y) × Set (X × Y)) := (p.1.2, B p)
  refine ⟨fun n t p ↦ U n (f ∘ t) (f p) ×ˢ V n (g ∘ t) (g p), fun n t p hp ↦ ?_,
    fun p hp hr ↦ ?_⟩
  · obtain ⟨ha, hb, hs⟩ := hab p hp
    obtain ⟨h₁, h₂⟩ := hu n (f ∘ t) (f p) ha
    obtain ⟨h₃, h₄⟩ := hv n (g ∘ t) (g p) hb
    exact ⟨prod_mem_nhds h₁ h₃, (prod_mono h₂ h₄).trans hs⟩
  have ha (n) := (hab _ (hp n)).1
  have hb (n) := (hab _ (hp n)).2.1
  have hs (n) := (hab _ (hp (n + 1))).2.2.trans (hr n)
  obtain ⟨x, hx, hxb⟩ := hw (f ∘ p) ha fun n a h ↦
    (hs n (show (a, _) ∈ _ from ⟨h, mem_of_mem_nhds (hb _)⟩)).1
  obtain ⟨y, hy, hyb⟩ := hz (g ∘ p) hb fun n b h ↦
    (hs n (show (_, b) ∈ _ from ⟨mem_of_mem_nhds (ha _), h⟩)).2
  refine ⟨(x, y), fun n ↦ (hab _ (hp n)).2.2 ⟨hx n, hy n⟩, fun W hW ↦ ?_⟩
  rw [nhds_prod_eq] at hW
  obtain ⟨C, hc, D, hd, hs'⟩ := mem_prod_iff.mp hW
  obtain ⟨i, hi⟩ := hxb C hc
  obtain ⟨j, hj⟩ := hyb D hd
  have hstep (n : ℕ) : (p (n + 1)).2 ⊆ A (p n) ×ˢ B (p n) :=
    (hr n).trans (prod_mono (hu n (past (f ∘ p) n) (f (p n)) (ha n)).2
      (hv n (past (g ∘ p) n) (g (p n)) (hb n)).2)
  have hanti : Antitone fun n ↦ (p n).2 :=
    antitone_nat_of_succ_le fun n ↦ (hstep n).trans (hab _ (hp n)).2.2
  refine ⟨max (i + 1) (j + 1), fun z hz ↦ hs' ?_⟩
  exact ⟨hi (hstep i (hanti (le_max_left ..) hz)).1, hj (hstep j (hanti (le_max_right ..) hz)).2⟩

private def WinsAt (x : X) : Prop :=
  ∃ V : (n : ℕ) → (Fin n → X × Set X) → X × Set X → Set X,
    (∀ n t p, p.2 ∈ 𝓝 p.1 → V n t p ∈ 𝓝 p.1 ∧ V n t p ⊆ p.2) ∧
    ∀ p : ℕ → X × Set X, (p 0).1 = x → (∀ n, (p n).2 ∈ 𝓝 (p n).1) →
      (∀ n, (p (n + 1)).2 ⊆ V n (fun i ↦ p i) (p n)) →
      ∃ z, (∀ n, z ∈ (p n).2) ∧ ∀ U ∈ 𝓝 z, ∃ n, (p n).2 ⊆ U

private def start : (n : ℕ) → (Fin n → X × Set X) → X × Set X → X
  | 0, _, p => p.1
  | _ + 1, t, _ => (t 0).1

private theorem of_winsAt (h : ∀ x : X, WinsAt x) : ConvergentlyStronglyChoquetSpace X := by
  unfold WinsAt at h
  choose V hv hw using h
  refine ⟨fun n t p ↦ V (start n t p) n t p, fun n t p ↦ hv _ n t p,
    fun p hp hs ↦ hw (p 0).1 p rfl hp ?_⟩
  intro n
  cases n <;> exact hs _

private theorem winsAt_of_openEmbedding (h : ConvergentlyStronglyChoquetSpace Y)
    {f : Y → X} (hf : IsOpenEmbedding f) (y : Y) : WinsAt (f y) := by
  classical
  obtain ⟨V, hv, hw⟩ := h
  let : Nonempty Y := ⟨y⟩
  let r := Function.invFun f
  have hr : LeftInverse r f := Function.leftInverse_invFun hf.injective
  let F (p : X × Set X) := (r p.1, f ⁻¹' p.2)
  let R (n : ℕ) (t : Fin n → X × Set X) (p : X × Set X) := f '' V n (F ∘ t) (F p)
  have hm (p : X × Set X) (hp : p.2 ∈ 𝓝 p.1) (hs : p.1 ∈ range f) :
      (F p).2 ∈ 𝓝 (F p).1 := by
    apply hf.continuous.continuousAt.preimage_mem_nhds
    change p.2 ∈ 𝓝 (f (r p.1))
    rwa [Function.invFun_eq hs]
  refine ⟨fun n t p ↦ if p.1 ∈ range f then R n t p else p.2, fun n t p hp ↦ ?_,
    fun p h0 hp hs ↦ ?_⟩
  · beta_reduce
    split_ifs with hmem
    · obtain ⟨h₁, h₂⟩ := hv n (F ∘ t) (F p) (hm p hp hmem)
      have hR : R n t p ∈ 𝓝 (f (r p.1)) := hf.isOpenMap.image_mem_nhds h₁
      rw [Function.invFun_eq hmem] at hR
      exact ⟨hR, image_subset_iff.mpr h₂⟩
    exact ⟨hp, Subset.rfl⟩
  have hmem (n) : (p n).1 ∈ range f := by
    induction n with
    | zero => exact ⟨y, h0.symm⟩
    | succ n ih =>
      have h' := hs n (mem_of_mem_nhds (hp (n + 1)))
      beta_reduce at h'
      rw [ite_eq_left ih] at h'
      exact image_subset_range _ _ h'
  have hs' (n) : (p (n + 1)).2 ⊆ R n (past p n) (p n) := by
    have ht := hs n
    beta_reduce at ht
    rwa [ite_eq_left (hmem n)] at ht
  have hm' (n) := hm (p n) (hp n) (hmem n)
  obtain ⟨z, hz, hb⟩ := hw (F ∘ p) hm' fun n i hi ↦
    hf.injective.mem_set_image.mp (hs' n hi)
  refine ⟨f z, hz, fun U hU ↦ ?_⟩
  obtain ⟨n, hn⟩ := hb (f ⁻¹' U) (hf.continuous.continuousAt.preimage_mem_nhds hU)
  exact ⟨n + 1, (hs' n).trans <| image_subset_iff.mpr
    ((hv n (F ∘ past p n) (F (p n)) (hm' n)).2.trans hn)⟩

/-- Convergent play is local on an open cover. -/
theorem of_openCover
    (h : ∀ x : X, ∃ U : Set X, x ∈ U ∧ IsOpen U ∧ ConvergentlyStronglyChoquetSpace U) :
    ConvergentlyStronglyChoquetSpace X := by
  refine of_winsAt fun x ↦ ?_
  obtain ⟨U, hx, ho, hu⟩ := h x
  exact winsAt_of_openEmbedding hu ho.isOpenEmbedding_subtypeVal ⟨x, hx⟩

/-- The first marked point determines the summand in which to play. -/
theorem sum_iff : ConvergentlyStronglyChoquetSpace (X ⊕ Y) ↔
    ConvergentlyStronglyChoquetSpace X ∧ ConvergentlyStronglyChoquetSpace Y := by
  refine ⟨fun h ↦ ⟨h.of_openEmbedding .inl, h.of_openEmbedding .inr⟩,
    fun ⟨h, k⟩ ↦ of_winsAt ?_⟩
  rintro (x | y)
  · exact winsAt_of_openEmbedding h .inl x
  · exact winsAt_of_openEmbedding k .inr y

end TopologyByExample.ConvergentlyStronglyChoquetSpace
