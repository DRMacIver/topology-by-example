/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Analysis.Real.Cardinality
import all TopologyByExample.Theorems.Develop

/-!
# Symmetrizable spaces that are determined by a rigid graph

Let `R` be a graph on a linearly ordered set of `𝔠` vertices. The points of the space are the pairs
`(v, w)` with `v < w`, and also the pairs `(v, w)` with `w < v` such that `v` and `w` are adjacent.
The line of a vertex consists of the pairs that contain this vertex. A set is closed if it
contains each line that it meets infinitely often.

Each point lies on two lines, and the cofinite topology of a set of `𝔠` points is symmetrizable, so
the space is symmetrizable. Its points are not `G_δ` sets. The lines are the minimal infinite
closed sets. If the graph has no automorphisms but the identity, then a homeomorphism fixes each
line. So it can only interchange the points `(v, w)` and `(w, v)`, and the homeomorphisms are
commuting involutions.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.GraphLines

variable {V : Type} [LinearOrder V] {R : V → V → Prop}

/-- Increasing pairs and decreasing adjacent pairs. -/
@[expose] def Pt (R : V → V → Prop) : Type := {p : V × V // p.1 ≠ p.2 ∧ (R p.1 p.2 ∨ p.1 < p.2)}

/-- The pairs that contain a vertex. -/
@[expose] def line (R : V → V → Prop) (v : V) : Set (Pt R) := {p | p.val.1 = v ∨ p.val.2 = v}

theorem mem_two {p : Pt R} {v w : V} (hvw : v ≠ w) (hv : p ∈ line R v) (hw : p ∈ line R w) :
    p.val = (v, w) ∨ p.val = (w, v) := by
  rcases hv with rfl | rfl <;> rcases hw with h | rfl
  · exact absurd h hvw
  · exact Or.inl rfl
  · exact Or.inr (by rw [← h])
  · exact absurd rfl hvw

theorem finite_inter {v w : V} (hvw : v ≠ w) : (line R v ∩ line R w).Finite := by
  refine ((toFinite {(v, w), (w, v)}).preimage (f := Subtype.val)
    Subtype.val_injective.injOn).subset ?_
  exact fun p hp ↦ mem_two hvw hp.1 hp.2

theorem exists_point {v w : V} (hvw : v ≠ w) : ∃ p : Pt R, p ∈ line R v ∧ p ∈ line R w := by
  rcases lt_or_gt_of_ne hvw with h | h
  · exact ⟨⟨(v, w), hvw, Or.inr h⟩, Or.inl rfl, Or.inr rfl⟩
  · exact ⟨⟨(w, v), hvw.symm, Or.inr h⟩, Or.inr rfl, Or.inl rfl⟩

theorem mk_line (hV : Cardinal.mk V = Cardinal.continuum) (v : V) :
    Cardinal.mk (line R v) = Cardinal.continuum := by
  refine le_antisymm ?_ ?_
  · refine (Cardinal.mk_set_le _).trans ((Cardinal.mk_subtype_le _).trans ?_)
    rw [Cardinal.mk_prod, Cardinal.lift_id, hV, Cardinal.continuum_mul_self]
  · have : Infinite V := Cardinal.infinite_iff.mpr (hV ▸ Cardinal.aleph0_le_continuum)
    choose f hf using fun w : ({v}ᶜ : Set V) ↦
      exists_point (R := R) (v := v) (w := w.val) fun h ↦ w.property h.symm
    have h1 : Function.Injective fun w ↦ (⟨f w, (hf w).1⟩ : line R v) := by
      intro w w' h
      have h2 : f w = f w' := congrArg Subtype.val h
      by_contra hne
      have h3 := mem_two (fun h ↦ hne (Subtype.ext h)) (hf w).2 (h2 ▸ (hf w').2)
      have h4 := (hf w).1
      rcases h3 with h3 | h3 <;> rcases h4 with h4 | h4 <;> rw [h3] at h4
      exacts [w.property h4, w'.property h4, w'.property h4, w.property h4]
    refine le_trans ?_ (Cardinal.mk_le_of_injective h1)
    rw [Cardinal.mk_compl_of_infinite _ (by
      rw [Cardinal.mk_singleton]
      exact Cardinal.one_lt_aleph0.trans_le (Cardinal.infinite_iff.mp this)), hV]

/-! ### The topology -/

/-- Open sets contain almost all points of each line that they meet. -/
instance : TopologicalSpace (Pt R) where
  IsOpen U := ∀ v, (line R v ∩ U).Nonempty → (line R v \ U).Finite
  isOpen_univ v _ := by simp
  isOpen_inter U W hU hW v h := by
    rw [sdiff_inter]
    exact (hU v (h.mono (inter_subset_inter_right _ inter_subset_left))).union
      (hW v (h.mono (inter_subset_inter_right _ inter_subset_right)))
  isOpen_sUnion S hS v := by
    rintro ⟨x, hx, U, hU, hxU⟩
    exact (hS U hU v ⟨x, hx, hxU⟩).subset (sdiff_subset_sdiff_right (subset_sUnion_of_mem hU))

theorem isOpen_iff {U : Set (Pt R)} :
    IsOpen U ↔ ∀ v, (line R v ∩ U).Nonempty → (line R v \ U).Finite := Iff.rfl

theorem isClosed_iff {F : Set (Pt R)} :
    IsClosed F ↔ ∀ v, (line R v ∩ F).Finite ∨ line R v ⊆ F := by
  rw [← isOpen_compl_iff, isOpen_iff]
  refine forall_congr' fun v ↦ ?_
  rw [sdiff_compl]
  constructor
  · intro h
    by_cases hF : line R v ⊆ F
    · exact Or.inr hF
    · exact Or.inl (h (not_subset.mp hF))
  · rintro h ⟨x, hx, hxF⟩
    exact h.resolve_right fun h' ↦ hxF (h' hx)

theorem isClosed_line (v : V) : IsClosed (line R v) := by
  refine isClosed_iff.mpr fun w ↦ ?_
  by_cases h : w = v
  · exact Or.inr (h ▸ Subset.rfl)
  · exact Or.inl (finite_inter h)

/-! ### Symmetric balls -/

theorem symmetrizable (hV : Cardinal.mk V = Cardinal.continuum) : Develop.Symmetrizable (Pt R) := by
  have he (v : V) : Nonempty (line R v ≃ CofiniteTopology ℝ) := by
    obtain ⟨g⟩ := Cardinal.eq.mp ((mk_line (R := R) hV v).trans Cardinal.mk_real.symm)
    exact ⟨g.trans CofiniteTopology.of⟩
  have e (v : V) := (he v).some
  obtain ⟨B, h1, h2, h3, h4, h5⟩ := Develop.cofiniteReal
  let C (n : ℕ) (p : Pt R) : Set (Pt R) :=
    {p' | p' = p ∨ ∃ v, ∃ hp : p ∈ line R v, ∃ hp' : p' ∈ line R v,
      e v ⟨p', hp'⟩ ∈ B n (e v ⟨p, hp⟩)}
  have hC (p : Pt R) : Antitone fun n ↦ C n p := fun m n hmn p' ↦
    Or.imp_right fun ⟨v, hp, hp', h⟩ ↦ ⟨v, hp, hp', h3 _ hmn h⟩
  refine ⟨C, fun n p ↦ Or.inl rfl, fun n p p' ↦ ?_, hC, fun p p' h ↦ ?_, fun U ↦ ?_⟩
  · rintro (h | ⟨v, hp, hp', h⟩)
    · exact Or.inl h.symm
    · exact Or.inr ⟨v, hp', hp, h2 _ _ _ h⟩
  · by_contra hne
    have key (v : V) : ∃ n, ∀ hp : p ∈ line R v, ∀ hp' : p' ∈ line R v,
        e v ⟨p', hp'⟩ ∉ B n (e v ⟨p, hp⟩) := by
      by_contra! hcon
      obtain ⟨hp, hp', -⟩ := hcon 0
      have := h4 (e v ⟨p, hp⟩) (e v ⟨p', hp'⟩) fun n ↦ (hcon n).2.2
      exact hne (congrArg Subtype.val ((e v).injective this))
    obtain ⟨m, hm⟩ := key p.val.1
    obtain ⟨n, hn⟩ := key p.val.2
    rcases h (max m n) with h | ⟨v, hp, hp', h⟩
    · exact hne h.symm
    · rcases id hp with rfl | rfl
      · exact hm hp hp' (h3 _ (le_max_left _ _) h)
      · exact hn hp hp' (h3 _ (le_max_right _ _) h)
  · constructor
    · intro hU p hpU
      have key (v : V) : ∃ n, ∀ hp : p ∈ line R v, ∀ p', ∀ hp' : p' ∈ line R v,
          e v ⟨p', hp'⟩ ∈ B n (e v ⟨p, hp⟩) → p' ∈ U := by
        by_cases hp : p ∈ line R v
        · have h6 : IsOpen {x | ((e v).symm x).val ∈ U} := by
            refine CofiniteTopology.isOpen_iff.mpr fun _ ↦ ?_
            have h7 := hU v ⟨p, hp, hpU⟩
            refine (h7.preimage (f := fun x ↦ ((e v).symm x).val)
              (Subtype.val_injective.comp (e v).symm.injective).injOn).subset fun x hx ↦ ?_
            exact ⟨((e v).symm x).property, hx⟩
          obtain ⟨n, hn⟩ := (h5 _).mp h6 (e v ⟨p, hp⟩) (by
            change ((e v).symm (e v ⟨p, hp⟩)).val ∈ U
            rwa [Equiv.symm_apply_apply])
          refine ⟨n, fun _ p' hp' h ↦ ?_⟩
          have : ((e v).symm (e v ⟨p', hp'⟩)).val ∈ U := hn h
          rwa [Equiv.symm_apply_apply] at this
        · exact ⟨0, fun h ↦ absurd h hp⟩
      obtain ⟨m, hm⟩ := key p.val.1
      obtain ⟨n, hn⟩ := key p.val.2
      refine ⟨max m n, fun p' ↦ ?_⟩
      rintro (rfl | ⟨v, hp, hp', h⟩)
      · exact hpU
      · rcases id hp with rfl | rfl
        · exact hm hp p' hp' (h3 _ (le_max_left _ _) h)
        · exact hn hp p' hp' (h3 _ (le_max_right _ _) h)
    · rintro h v ⟨p, hp, hpU⟩
      have h6 : IsOpen {x | ((e v).symm x).val ∈ U} := by
        refine (h5 _).mpr fun x hx ↦ ?_
        obtain ⟨n, hn⟩ := h _ hx
        refine ⟨n, fun y hy ↦ hn (Or.inr ⟨v, ((e v).symm x).property, ((e v).symm y).property, ?_⟩)⟩
        rw [Subtype.coe_eta, Subtype.coe_eta, Equiv.apply_symm_apply, Equiv.apply_symm_apply]
        exact hy
      have h7 := CofiniteTopology.isOpen_iff.mp h6 ⟨e v ⟨p, hp⟩, by
        change ((e v).symm (e v ⟨p, hp⟩)).val ∈ U
        rwa [Equiv.symm_apply_apply]⟩
      refine (h7.image fun x ↦ ((e v).symm x).val).subset fun p' hp' ↦ ⟨e v ⟨p', hp'.1⟩, ?_, ?_⟩
      · change ((e v).symm (e v ⟨p', hp'.1⟩)).val ∉ U
        rw [Equiv.symm_apply_apply]
        exact hp'.2
      · dsimp only
        rw [Equiv.symm_apply_apply]

theorem infinite_line (hV : Cardinal.mk V = Cardinal.continuum) (v : V) :
    (line R v).Infinite := by
  refine infinite_coe_iff.mp (Cardinal.infinite_iff.mpr ?_)
  rw [mk_line hV]
  exact Cardinal.aleph0_le_continuum

/-- Points are not `G_δ` sets. -/
theorem not_isGδ (hV : Cardinal.mk V = Cardinal.continuum) (p : Pt R) :
    ¬ IsGδ ({p} : Set (Pt R)) := by
  intro h
  obtain ⟨f, hf, hp⟩ := h.eq_iInter_nat
  have h1 : line R p.val.1 ⊆ {p} ∪ ⋃ n, line R p.val.1 \ f n := by
    intro x hx
    by_cases h : x ∈ ⋂ n, f n
    · exact Or.inl (hp.symm.subset h)
    · obtain ⟨n, hn⟩ := not_forall.mp (fun h' ↦ h (mem_iInter.mpr h'))
      exact Or.inr (mem_iUnion.mpr ⟨n, hx, hn⟩)
  have h2 : (line R p.val.1).Countable := by
    refine ((countable_singleton p).union (countable_iUnion fun n ↦ ?_)).mono h1
    exact (hf n _ ⟨p, Or.inl rfl, mem_iInter.mp (hp.subset rfl) n⟩).countable
  have h3 := Cardinal.mk_le_aleph0_iff.mpr h2.to_subtype
  rw [mk_line hV] at h3
  exact h3.not_gt Cardinal.aleph0_lt_continuum

/-! ### Homeomorphisms -/

/-- Homeomorphisms permute the lines. -/
theorem exists_image (hV : Cardinal.mk V = Cardinal.continuum) (h : Pt R ≃ₜ Pt R) (v : V) :
    ∃ w, h '' line R v = line R w := by
  have hc : IsClosed (h '' line R v) := h.isClosedMap _ (isClosed_line v)
  have hi : (h '' line R v).Infinite := (infinite_line hV v).image h.injective.injOn
  have hmin (B : Set (Pt R)) (hB : B ⊆ h '' line R v) (hBc : IsClosed B) (hBi : B.Infinite) :
      B = h '' line R v := by
    have h1 : h ⁻¹' B ⊆ line R v := fun x hx ↦ by
      obtain ⟨y, hy, hxy⟩ := hB hx
      exact h.injective hxy ▸ hy
    have h2 : line R v ⊆ h ⁻¹' B := by
      refine (isClosed_iff.mp (hBc.preimage h.continuous) v).resolve_left fun h2 ↦ ?_
      rw [inter_eq_right.mpr h1] at h2
      refine hBi ((h2.image h).subset fun x hx ↦ ?_)
      rw [h.image_preimage]
      exact hx
    rw [← h1.antisymm h2, h.image_preimage]
  by_cases hw : ∃ w, line R w ⊆ h '' line R v
  · obtain ⟨w, hw⟩ := hw
    exact ⟨w, (hmin _ hw (isClosed_line w) (infinite_line hV w)).symm⟩
  · push Not at hw
    obtain ⟨p, hp⟩ := hi.nonempty
    have h1 : h '' line R v \ {p} = h '' line R v := by
      refine hmin _ sdiff_subset (isClosed_iff.mpr fun w ↦ Or.inl ?_)
        (hi.sdiff (finite_singleton p))
      exact ((isClosed_iff.mp hc w).resolve_right (hw w)).subset
        (inter_subset_inter_right _ sdiff_subset)
    exact absurd rfl (h1.symm.subset hp).2

theorem line_injective (hV : Cardinal.mk V = Cardinal.continuum) :
    Function.Injective (line R) := by
  intro v w h
  by_contra hne
  have := finite_inter (R := R) hne
  rw [h, inter_self] at this
  exact infinite_line hV w this

/-- The graph has only one automorphism. -/
@[expose] def Rigid (R : V → V → Prop) : Prop :=
  ∀ σ : V ≃ V, (∀ v w, R v w ↔ R (σ v) (σ w)) → ∀ v, σ v = v

private theorem adj_iff (hs : ∀ v w, R v w → R w v) {v w : V} (hvw : v ≠ w) :
    R v w ↔ ∃ p p' : Pt R, p ≠ p' ∧ (p ∈ line R v ∧ p ∈ line R w) ∧
      p' ∈ line R v ∧ p' ∈ line R w := by
  constructor
  · intro h
    refine ⟨⟨(v, w), hvw, Or.inl h⟩, ⟨(w, v), hvw.symm, Or.inl (hs _ _ h)⟩, fun h' ↦ ?_,
      ⟨Or.inl rfl, Or.inr rfl⟩, Or.inr rfl, Or.inl rfl⟩
    have h1 : v = w := congrArg (fun p : Pt R ↦ p.val.1) h'
    exact hvw h1
  · rintro ⟨p, p', hne, ⟨h1, h2⟩, h3, h4⟩
    have key (a b : Pt R) (ha : a.val = (v, w)) (hb : b.val = (w, v)) : R v w := by
      have h5 := a.property.2
      have h6 := b.property.2
      rw [ha] at h5
      rw [hb] at h6
      rcases h5 with h5 | h5
      · exact h5
      · exact h6.elim (hs _ _) fun h6 ↦ absurd (lt_trans h5 h6) (lt_irrefl _)
    rcases mem_two hvw h1 h2 with h5 | h5 <;> rcases mem_two hvw h3 h4 with h6 | h6
    · exact absurd (Subtype.ext (h5.trans h6.symm)) hne
    · exact key p p' h5 h6
    · exact key p' p h6 h5
    · exact absurd (Subtype.ext (h5.trans h6.symm)) hne

/-- For a rigid graph, homeomorphisms move points only to points with the same two vertices. -/
theorem fix (hV : Cardinal.mk V = Cardinal.continuum) (hs : ∀ v w, R v w → R w v)
    (hi : ∀ v, ¬ R v v) (hR : Rigid R) (h : Pt R ≃ₜ Pt R) (p : Pt R) :
    (h p).val = p.val ∨ (h p).val = p.val.swap := by
  choose σ hσ using exists_image hV h
  choose τ hτ using exists_image hV h.symm
  have h1 (v) : τ (σ v) = v := by
    refine line_injective (R := R) hV ?_
    rw [← hτ, ← hσ, image_image]
    simp
  have h2 (v) : σ (τ v) = v := by
    refine line_injective (R := R) hV ?_
    rw [← hσ, ← hτ, image_image]
    simp
  have hmem {x : Pt R} {v : V} : h x ∈ line R (σ v) ↔ x ∈ line R v := by
    rw [← hσ]
    exact h.injective.mem_set_image
  have h3 : ∀ v, σ v = v := by
    refine hR ⟨σ, τ, h1, h2⟩ fun v w ↦ ?_
    change R v w ↔ R (σ v) (σ w)
    by_cases hvw : v = w
    · subst hvw
      exact iff_of_false (hi _) (hi _)
    have hvw' : σ v ≠ σ w := fun h ↦ hvw (by rw [← h1 v, h, h1])
    rw [adj_iff hs hvw, adj_iff hs hvw']
    constructor
    · rintro ⟨x, y, hxy, ⟨h4, h5⟩, h6, h7⟩
      exact ⟨h x, h y, fun h' ↦ hxy (h.injective h'), ⟨hmem.mpr h4, hmem.mpr h5⟩,
        hmem.mpr h6, hmem.mpr h7⟩
    · rintro ⟨x, y, hxy, ⟨h4, h5⟩, h6, h7⟩
      obtain ⟨x, rfl⟩ := h.surjective x
      obtain ⟨y, rfl⟩ := h.surjective y
      exact ⟨x, y, fun h' ↦ hxy (h' ▸ rfl), ⟨hmem.mp h4, hmem.mp h5⟩, hmem.mp h6, hmem.mp h7⟩
  have h4 : h p ∈ line R p.val.1 := by
    have := hmem.mpr (show p ∈ line R p.val.1 from Or.inl rfl)
    rwa [h3] at this
  have h5 : h p ∈ line R p.val.2 := by
    have := hmem.mpr (show p ∈ line R p.val.2 from Or.inr rfl)
    rwa [h3] at this
  exact mem_two p.property.1 h4 h5

theorem fix_fix {h : Pt R ≃ₜ Pt R} (hh : ∀ p, (h p).val = p.val ∨ (h p).val = p.val.swap)
    (p : Pt R) : h (h p) = p := by
  rcases hh p with h1 | h1
  · have h2 : h p = p := Subtype.ext h1
    rw [h2, h2]
  · rcases hh (h p) with h2 | h2
    · have h3 := h.injective (Subtype.ext h2)
      rw [h3, h3]
    · refine Subtype.ext ?_
      rw [h2, h1, Prod.swap_swap]

theorem torsion (hV : Cardinal.mk V = Cardinal.continuum) (hs : ∀ v w, R v w → R w v)
    (hi : ∀ v, ¬ R v v) (hR : Rigid R) : TorsionHomeomorphismGroup (Pt R) :=
  ⟨fun h ↦ ⟨2, by omega, funext fun p ↦ fix_fix (fix hV hs hi hR h) p⟩⟩

theorem abelian (hV : Cardinal.mk V = Cardinal.continuum) (hs : ∀ v w, R v w → R w v)
    (hi : ∀ v, ¬ R v v) (hR : Rigid R) : AbelianHomeomorphismGroup (Pt R) := by
  refine ⟨fun f g ↦ ?_⟩
  -- the composite is an involution as well
  have h1 := fix_fix (fix hV hs hi hR (f.trans g))
  have h2 := fix_fix (fix hV hs hi hR f)
  have h3 := fix_fix (fix hV hs hi hR g)
  refine Homeomorph.ext fun p ↦ ?_
  change g (f p) = f (g p)
  have h4 : g (f (g (f (f (g p))))) = f (g p) := h1 (f (g p))
  rwa [h2, h3] at h4

end TopologyByExample.OpenProblems.Resolved.GraphLines
