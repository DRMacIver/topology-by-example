/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ConnectedEfimov.Restrict
public import TopologyByExample.OpenProblems.Resolved.ConnectedEfimov.Ladders

/-!
# Gluing consecutive fibres of the restricted resolution

Fix two distinct points `l` and `r` of `F`. In the restricted resolution we identify, for every
countable ordinal `a`, the point at height `a` with free coordinate `r` and the point at height
`a + 1` with free coordinate `l`. Every class has at most two points.

The relation is closed when blocks are adjacent below limit stages and consecutive labels become
close. Along an ultrafilter on glued pairs converging to `(p, q)`, either the heights of the pairs
are eventually constant, or they increase to a limit stage `b`; in the latter case the free
coordinates at `b` of the two members of a pair are labels of the same or of consecutive blocks,
so `p` and `q` have the same coordinate at `b`, and `p = q`.

This file was written by Claude Opus (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology Function TopologicalSpace OnePoint Order

namespace TopologyByExample.ConnectedEfimov

open EfimovResolution

noncomputable section

/-- Labels tend to infinity. -/
public theorem tendsto_label : Tendsto label atTop atTop := by
  refine tendsto_atTop_atTop.2 fun N ↦ ⟨N ^ 2, fun n hn ↦ ?_⟩
  rw [label_eq_sqrt, ← Nat.sqrt_eq' N]
  exact Nat.sqrt_le_sqrt hn

variable (G : Scheme) {X : Type} [TopologicalSpace X] (f : ℕ ↪ X) (F : Set X) (l r : X)

/-- `p` lies at height `a` with free coordinate `r`, and `q` at height `a + 1` with free
coordinate `l`. -/
@[expose] public def Step (p q : R G f F) : Prop :=
  ∃ a : OmegaOne, height G f p.val = OnePoint.some a ∧
    height G f q.val = OnePoint.some (succ a) ∧
    coord G f a p.val = r ∧ coord G f (succ a) q.val = l

/-- The gluing relation. -/
@[expose] public def Glued (p q : R G f F) : Prop :=
  p = q ∨ Step G f F l r p q ∨ Step G f F l r q p

variable {G f F l r}

omit [TopologicalSpace X] in
public theorem Step.left_unique {p p' q : R G f F} (h : Step G f F l r p q)
    (h' : Step G f F l r p' q) : p = p' := by
  obtain ⟨a, hp, hq, hpr, -⟩ := h
  obtain ⟨a', hp', hq', hpr', -⟩ := h'
  have ha : a = a' := succ_injective (OnePoint.coe_injective (hq.symm.trans hq'))
  subst ha
  exact Subtype.ext (eq_of_height_coord G f hp hp' (hpr.trans hpr'.symm))

omit [TopologicalSpace X] in
public theorem Step.right_unique {p q q' : R G f F} (h : Step G f F l r p q)
    (h' : Step G f F l r p q') : q = q' := by
  obtain ⟨a, hp, hq, -, hql⟩ := h
  obtain ⟨a', hp', hq', -, hql'⟩ := h'
  have ha : a = a' := OnePoint.coe_injective (hp.symm.trans hp')
  subst ha
  exact Subtype.ext (eq_of_height_coord G f hq hq' (hql.trans hql'.symm))

omit [TopologicalSpace X] in
public theorem Step.not_step (hlr : l ≠ r) {p q w : R G f F} (h : Step G f F l r p q)
    (h' : Step G f F l r q w) : False := by
  obtain ⟨a, -, hq, -, hql⟩ := h
  obtain ⟨a', hq', -, hqr, -⟩ := h'
  have ha : succ a = a' := OnePoint.coe_injective (hq.symm.trans hq')
  subst ha
  exact hlr (hql.symm.trans hqr)

variable (G f F l r)

omit [TopologicalSpace X] in
public theorem glued_equivalence (hlr : l ≠ r) : Equivalence (Glued G f F l r) := by
  refine ⟨fun p ↦ Or.inl rfl, ?_, ?_⟩
  · rintro p q (rfl | h | h)
    · exact Or.inl rfl
    · exact Or.inr (Or.inr h)
    · exact Or.inr (Or.inl h)
  · rintro p q w (rfl | hpq | hqp) (rfl | hqw | hwq)
    · exact Or.inl rfl
    · exact Or.inr (Or.inl hqw)
    · exact Or.inr (Or.inr hwq)
    · exact Or.inr (Or.inl hpq)
    · exact (hpq.not_step hlr hqw).elim
    · exact Or.inl (hpq.left_unique hwq)
    · exact Or.inr (Or.inr hqp)
    · exact Or.inl (hqp.right_unique hqw)
    · exact (hwq.not_step hlr hqp).elim

/-- The gluing setoid. -/
@[expose] public def glueSetoid (hlr : l ≠ r) : Setoid (R G f F) :=
  ⟨Glued G f F l r, glued_equivalence G f F l r hlr⟩

omit [TopologicalSpace X] in
public theorem glueSetoid_apply (hlr : l ≠ r) (p q : R G f F) :
    glueSetoid G f F l r hlr p q ↔ Glued G f F l r p q := Iff.rfl

omit [TopologicalSpace X] in
public theorem Glued.symm {p q : R G f F} (h : Glued G f F l r p q) : Glued G f F l r q p := by
  rcases h with rfl | h | h
  · exact Or.inl rfl
  · exact Or.inr (Or.inr h)
  · exact Or.inr (Or.inl h)

omit [TopologicalSpace X] in
/-- Finitely many blocks below a stage are bounded strictly below it. -/
public theorem blocks_below {b : OmegaOne} (hb : ⊥ < b) (N : ℕ) :
    ∃ c < b, ∀ j < N, G.block b j ⊆ cut c := by
  have cut_mono {a c : OmegaOne} (h : a ≤ c) : cut a ⊆ cut c := image_mono (Iic_subset_Iic.mpr h)
  induction N with
  | zero => exact ⟨⊥, hb, fun j hj ↦ absurd hj (Nat.not_lt_zero j)⟩
  | succ N ih =>
    obtain ⟨c, hcb, hc⟩ := ih
    by_cases hne : (G.block b N).Nonempty
    · obtain ⟨c', hc'b, hc'⟩ := G.below hne
      refine ⟨max c c', max_lt hcb hc'b, fun j hj ↦ ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.1 hj with hj | rfl
      · exact (hc j hj).trans (cut_mono (le_max_left _ _))
      · exact hc'.trans (cut_mono (le_max_right _ _))
    · refine ⟨c, hcb, fun j hj ↦ ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.1 hj with hj | rfl
      · exact hc j hj
      · rw [not_nonempty_iff_eq_empty.1 hne]
        exact empty_subset _

variable [T2Space X]

/-- Limits of glued pairs are glued. -/
public theorem glued_of_mem_closure (hadj : Adjacent G)
    (hslow : ∀ {ι : Type} {L : Filter ι} {m : ι → ℕ} {x : X}, Tendsto m L atTop →
      Tendsto (fun i ↦ f (m i)) L (𝓝 x) → Tendsto (fun i ↦ f (m i + 1)) L (𝓝 x))
    {x : R G f F × R G f F} (hx : x ∈ closure {x | Step G f F l r x.1 x.2}) :
    Glued G f F l r x.1 x.2 := by
  obtain ⟨p, q⟩ := x
  change Glued G f F l r p q
  obtain ⟨U, hSU, hU⟩ := mem_closure_iff_ultrafilter.1 hx
  have hp : Tendsto (fun x : R G f F × R G f F ↦ x.1.val) U (𝓝 p.val) :=
    ((continuous_subtypeVal.comp continuous_fst).tendsto (p, q)).comp hU
  have hq : Tendsto (fun x : R G f F × R G f F ↦ x.2.val) U (𝓝 q.val) :=
    ((continuous_subtypeVal.comp continuous_snd).tendsto (p, q)).comp hU
  have hph := ((height_cont G f).tendsto _).comp hp
  have hqh := ((height_cont G f).tendsto _).comp hq
  have hex : ∀ x : R G f F × R G f F, ∃ a : OmegaOne, Step G f F l r x.1 x.2 →
      height G f x.1.val = OnePoint.some a ∧ height G f x.2.val = OnePoint.some (succ a) ∧
      coord G f a x.1.val = r ∧ coord G f (succ a) x.2.val = l := fun x ↦ by
    by_cases hx : Step G f F l r x.1 x.2
    · obtain ⟨a, ha⟩ := hx
      exact ⟨a, fun _ ↦ ha⟩
    · exact ⟨⊥, fun h ↦ (hx h).elim⟩
  choose α hα using hex
  have hev : ∀ᶠ x in (U : Filter (R G f F × R G f F)), height G f x.1.val = OnePoint.some (α x) ∧
      height G f x.2.val = OnePoint.some (succ (α x)) ∧
      coord G f (α x) x.1.val = r ∧ coord G f (succ (α x)) x.2.val = l :=
    Filter.mem_of_superset hSU fun x hx ↦ hα x hx
  cases hpb : height G f p.val with
  | none =>
    left
    have hqinf : height G f q.val = ∞ := by
      cases hqb : height G f q.val with
      | none => rfl
      | some c =>
        exfalso
        have h1 : ∀ᶠ x in (U : Filter (R G f F × R G f F)), height G f x.2.val ∈ cut c :=
          hqh ((cut_clopen c).isOpen.mem_nhds (by rw [hqb]; exact cut_mem.mpr le_rfl))
        have h2 : ∀ᶠ x in (U : Filter (R G f F × R G f F)), height G f x.1.val ∈ cut c := by
          filter_upwards [h1, hev] with x h1 ⟨e1, e2, _, _⟩
          rw [e2] at h1
          rw [e1]
          exact cut_mem.mpr ((le_succ _).trans (cut_mem.mp h1))
        have := (cut_clopen c).isClosed.mem_of_tendsto hph h2
        rw [hpb] at this
        exact top_out c this
    exact Subtype.ext (eq_of_height_infty G f hpb hqinf)
  | some b =>
    rcases U.em (fun x ↦ α x = b) with hcst | hne
    · right
      left
      have e1 : ∀ᶠ x in (U : Filter (R G f F × R G f F)), x.1.val = sect G f b r := by
        filter_upwards [hev, hcst] with x ⟨e1, _, e3, _⟩ hb
        rw [hb] at e1 e3
        rw [eq_sect e1, e3]
      have e2 : ∀ᶠ x in (U : Filter (R G f F × R G f F)), x.2.val = sect G f (succ b) l := by
        filter_upwards [hev, hcst] with x ⟨_, e2, _, e4⟩ hb
        rw [hb] at e2 e4
        rw [eq_sect e2, e4]
      have hpv : p.val = sect G f b r :=
        tendsto_nhds_unique hp (tendsto_const_nhds.congr' (e1.mono fun _ hx ↦ hx.symm))
      have hqv : q.val = sect G f (succ b) l :=
        tendsto_nhds_unique hq (tendsto_const_nhds.congr' (e2.mono fun _ hx ↦ hx.symm))
      refine ⟨b, ?_, ?_, ?_, ?_⟩
      · rw [hpv, height_sect]
      · rw [hqv, height_sect]
      · rw [hpv, coord_sect]
      · rw [hqv, coord_sect]
    · left
      have hlt : ∀ᶠ x in (U : Filter (R G f F × R G f F)), α x < b := by
        filter_upwards
          [hph ((cut_clopen b).isOpen.mem_nhds (by rw [hpb]; exact cut_mem.mpr le_rfl)),
          hev, hne] with x h1 ⟨e1, _⟩ h3
        have h1' : height G f x.1.val ∈ cut b := h1
        rw [e1] at h1'
        exact lt_of_le_of_ne (cut_mem.mp h1') h3
      have hlim : IsSuccLimit b := by
        by_contra hnl
        have h1 : ∀ᶠ x in (U : Filter (R G f F × R G f F)),
            height G f x.1.val = OnePoint.some b :=
          hph ((isOpen_singleton_of_not_isSuccLimit hnl).mem_nhds (by rw [hpb]; exact rfl))
        obtain ⟨x, h1, ⟨e1, -⟩, h3⟩ := (h1.and (hev.and hne)).exists
        rw [e1] at h1
        exact h3 (OnePoint.coe_injective h1)
      have hgt : ∀ c < b, ∀ᶠ x in (U : Filter (R G f F × R G f F)), c < α x := fun c hc ↦ by
        have hO : IsOpen ((OnePoint.some : OmegaOne → Height) '' Ioi c) :=
          OnePoint.isOpenEmbedding_coe.isOpenMap _ isOpen_Ioi
        filter_upwards [hph (hO.mem_nhds (by rw [hpb]; exact ⟨b, hc, rfl⟩)), hev]
          with x ⟨a, ha, he⟩ ⟨e1, _⟩
        simp only [comp_apply] at he
        rw [e1] at he
        rw [← OnePoint.coe_injective he]
        exact ha
      have hqb : height G f q.val = OnePoint.some b := by
        have hin : height G f q.val ∈ cut b :=
          (cut_clopen b).isClosed.mem_of_tendsto hqh (by
            filter_upwards [hev, hlt] with x ⟨_, e2, _⟩ h
            simp only [comp_apply]
            rw [e2]
            exact cut_mem.mpr (hlim.succ_lt h).le)
        obtain ⟨c, hcb, hc⟩ := hin
        rcases (show c ≤ b from hcb).lt_or_eq with hcb | rfl
        · exfalso
          have h1 : ∀ᶠ x in (U : Filter (R G f F × R G f F)), height G f x.2.val ∈ cut c :=
            hqh ((cut_clopen c).isOpen.mem_nhds (by rw [← hc]; exact cut_mem.mpr le_rfl))
          obtain ⟨x, h1, ⟨-, e2, -⟩, h3⟩ := (h1.and (hev.and (hgt c hcb))).exists
          rw [e2] at h1
          exact (h3.trans (lt_succ (α x))).not_ge (cut_mem.mp h1)
        · exact hc.symm
      have hblk : ∀ x : R G f F × R G f F, ∃ nm : ℕ × ℕ, α x < b →
          ((α x : OmegaOne) : Height) ∈ G.block b nm.1 ∧
          ((succ (α x) : OmegaOne) : Height) ∈ G.block b nm.2 := fun x ↦ by
        by_cases hx : α x < b
        · obtain ⟨n, hn⟩ := G.cover hx
          obtain ⟨m, hm⟩ := G.cover (hlim.succ_lt hx)
          exact ⟨(n, m), fun _ ↦ ⟨hn, hm⟩⟩
        · exact ⟨(0, 0), fun h ↦ (hx h).elim⟩
      choose nm hnm using hblk
      have hc1 : ∀ᶠ x in (U : Filter (R G f F × R G f F)),
          coord G f b x.1.val = f (label (nm x).1) := by
        filter_upwards [hev, hlt] with x ⟨e1, _⟩ h
        exact (x.1.val.property b).2 _ (show height G f x.1.val ∈ _ from e1 ▸ (hnm x h).1)
      have hc2 : ∀ᶠ x in (U : Filter (R G f F × R G f F)),
          coord G f b x.2.val = f (label (nm x).2) := by
        filter_upwards [hev, hlt] with x ⟨_, e2, _⟩ h
        exact (x.2.val.property b).2 _ (show height G f x.2.val ∈ _ from e2 ▸ (hnm x h).2)
      have hadj' : ∀ᶠ x in (U : Filter (R G f F × R G f F)), label (nm x).2 = label (nm x).1 ∨
          label (nm x).2 = label (nm x).1 + 1 := by
        filter_upwards [hlt] with x h
        rcases hadj hlim (hnm x h).1 (hnm x h).2 with e | e
        · left
          rw [e]
        · rw [e]
          exact label_succ _
      have hn_top : Tendsto (fun x ↦ (nm x).1) (U : Filter (R G f F × R G f F)) atTop := by
        refine tendsto_atTop.2 fun N ↦ ?_
        obtain ⟨c, hcb, hc⟩ := blocks_below G hlim.bot_lt N
        filter_upwards [hgt c hcb, hlt] with x h1 h2
        by_contra hN
        exact (cut_mem.mp (hc _ (not_le.1 hN) (hnm x h2).1)).not_gt h1
      have hcp : Tendsto (fun x : R G f F × R G f F ↦ coord G f b x.1.val) U
          (𝓝 (coord G f b p.val)) := ((coord_cont G f b).tendsto _).comp hp
      have hcq : Tendsto (fun x : R G f F × R G f F ↦ coord G f b x.2.val) U
          (𝓝 (coord G f b q.val)) := ((coord_cont G f b).tendsto _).comp hq
      have hfp : Tendsto (fun x ↦ f (label (nm x).1)) U (𝓝 (coord G f b p.val)) :=
        hcp.congr' hc1
      have hcoord : coord G f b p.val = coord G f b q.val := by
        rcases U.eventually_or.1 hadj' with he | he
        · refine tendsto_nhds_unique hfp (hcq.congr' ?_)
          filter_upwards [hc2, he] with x h1 h2
          rw [h1, h2]
        · refine tendsto_nhds_unique (hslow (tendsto_label.comp hn_top) hfp) (hcq.congr' ?_)
          filter_upwards [hc2, he] with x h1 h2
          rw [h1, h2]
          rfl
      exact Subtype.ext (eq_of_height_coord G f hpb hqb hcoord)

/-- The gluing relation is closed. -/
public theorem isClosed_glued (hadj : Adjacent G)
    (hslow : ∀ {ι : Type} {L : Filter ι} {m : ι → ℕ} {x : X}, Tendsto m L atTop →
      Tendsto (fun i ↦ f (m i)) L (𝓝 x) → Tendsto (fun i ↦ f (m i + 1)) L (𝓝 x)) :
    IsClosed {x : R G f F × R G f F | Glued G f F l r x.1 x.2} := by
  have heq : {x : R G f F × R G f F | Glued G f F l r x.1 x.2} =
      ({x | x.1 = x.2} ∪ {x | Step G f F l r x.1 x.2}) ∪ {x | Step G f F l r x.2 x.1} := by
    ext x
    simp only [Glued, mem_union, mem_ofPred_eq, or_assoc]
  refine closure_subset_iff_isClosed.1 ?_
  rw [heq, closure_union, closure_union, (isClosed_eq continuous_fst continuous_snd).closure_eq]
  refine union_subset (union_subset (fun x hx ↦ Or.inl (Or.inl hx)) fun x hx ↦ ?_) fun x hx ↦ ?_
  · have := glued_of_mem_closure G f F l r hadj hslow hx
    simpa only [Glued, mem_union, mem_ofPred_eq, or_assoc] using this
  · have hs : x.swap ∈ closure {x : R G f F × R G f F | Step G f F l r x.1 x.2} :=
      map_mem_closure continuous_swap hx fun y hy ↦ hy
    have := (glued_of_mem_closure G f F l r hadj hslow hs).symm
    simpa only [Glued, mem_union, mem_ofPred_eq, or_assoc, Prod.fst_swap, Prod.snd_swap]
      using this

end

end TopologyByExample.ConnectedEfimov
