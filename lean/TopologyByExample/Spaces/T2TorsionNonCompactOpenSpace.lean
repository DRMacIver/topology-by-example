/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RigidAttachments
import Mathlib.Tactic.TypeStar

/-!
# Hausdorff torsion homeomorphism group spaces failing compact-open continuity

A Hausdorff version of `TorsionHomeoNonCompactOpenSpace`: instead of a non-$T_1$ specialization
chain of markers, each index $j \in \mathbb{N}$ carries three copies of the pairwise
non-homeomorphic compact connected rigid metrizable subtree `RigidSubtree j`. Every homeomorphism
fixes the apex and permutes each triple identically on each subtree, so $\operatorname{Homeo}(X)$
embeds into $\prod_{j \in \mathbb{N}} S_3$ and is torsion of exponent $6$. Composition fails to be
continuous in the compact-open topology along `Nat.pair n k` ($k \to \infty$, then $n \to \infty$).

We also include `DoublePoint := Bool × Point`, whose homeomorphism group is torsion (exponent
dividing $720$) and non-compact-open, while lacking the homeomorphism fixed-point property.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace

/-- Carrier of the Hausdorff torsion non-compact-open space. -/
inductive Point where
  | apex
  | piece (j : ℕ) (c : Fin 3) (x : RigidSubtree j)

open Point

/-- Basic open neighbourhood of `apex`. -/
def hood (n : ℕ) : Set Point :=
  {p | match p with
    | apex => True
    | piece j c _ => (c = 0 ∧ n ≤ j) ∨ (c = 1 ∧ n ≤ j.unpair.1)}

private theorem hood_anti {m n : ℕ} (h : m ≤ n) : hood n ⊆ hood m := by
  rintro (_ | ⟨j, c, x⟩) hp
  · trivial
  · exact hp.imp (And.imp_right (h.trans ·)) (And.imp_right (h.trans ·))

instance : TopologicalSpace Point where
  IsOpen U :=
    (∀ j c, IsOpen {x : RigidSubtree j | piece j c x ∈ U}) ∧
    (apex ∈ U → ∃ n, hood n ⊆ U)
  isOpen_univ := ⟨fun _ _ ↦ isOpen_univ, fun _ ↦ ⟨0, subset_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun j c ↦ (hU.1 j c).inter (hV.1 j c), fun h ↦ ?_⟩
    obtain ⟨m, hm⟩ := hU.2 h.1
    obtain ⟨n, hn⟩ := hV.2 h.2
    exact ⟨max m n, subset_inter ((hood_anti (le_max_left ..)).trans hm)
      ((hood_anti (le_max_right ..)).trans hn)⟩
  isOpen_sUnion F hF := by
    refine ⟨fun j c ↦ ?_, ?_⟩
    · have : {x : RigidSubtree j | piece j c x ∈ ⋃₀ F} =
          ⋃ U ∈ F, {x : RigidSubtree j | piece j c x ∈ U} := by ext; simp only [mem_sUnion,
              mem_ofPred_eq, mem_iUnion, exists_prop]
      rw [this]
      exact isOpen_biUnion fun U hU ↦ (hF U hU).1 j c
    · rintro ⟨U, hUF, ha⟩
      obtain ⟨n, hn⟩ := (hF U hUF).2 ha
      exact ⟨n, hn.trans (subset_sUnion_of_mem hUF)⟩

/-- `Point` is nonempty. -/
instance nonempty : Nonempty Point := ⟨apex⟩

/-- `Point` is nontrivial. -/
instance nontrivial : Nontrivial Point :=
  ⟨⟨apex, piece 0 0 (RigidSubtree.root 0), fun h ↦ by cases h⟩⟩

private theorem isOpen_hood (n : ℕ) : IsOpen (hood n) := by
  refine ⟨fun j c ↦ ?_, fun _ ↦ ⟨n, Subset.rfl⟩⟩
  by_cases h : (c = 0 ∧ n ≤ j) ∨ (c = 1 ∧ n ≤ j.unpair.1)
  · have heq : {x : RigidSubtree j | piece j c x ∈ hood n} = univ := by ext x; simp only [hood,
      Fin.isValue, mem_ofPred_eq, h, ofPred_true, mem_univ]
    rw [heq]; exact isOpen_univ
  · have heq : {x : RigidSubtree j | piece j c x ∈ hood n} = ∅ := by ext x; simp only [hood,
      Fin.isValue, mem_ofPred_eq, h, ofPred_false, mem_empty_iff_false]
    rw [heq]; exact isOpen_empty

private theorem isClosed_hood (n : ℕ) : IsClosed (hood n) := by
  rw [← isOpen_compl_iff]
  refine ⟨fun j c ↦ ?_, fun h ↦ (h trivial).elim⟩
  by_cases h : (c = 0 ∧ n ≤ j) ∨ (c = 1 ∧ n ≤ j.unpair.1)
  · have heq : {x : RigidSubtree j | piece j c x ∈ (hood n)ᶜ} = ∅ := by ext x; simp only [hood,
      Fin.isValue, mem_compl_iff, mem_ofPred_eq, h, not_true_eq_false, ofPred_false,
      mem_empty_iff_false]
    rw [heq]; exact isOpen_empty
  · have heq : {x : RigidSubtree j | piece j c x ∈ (hood n)ᶜ} = univ := by ext x; simp only [hood,
      Fin.isValue, mem_compl_iff, mem_ofPred_eq, h, not_false_eq_true, ofPred_true, mem_univ]
    rw [heq]; exact isOpen_univ

private theorem isOpen_piece_image (j : ℕ) (c : Fin 3) {V : Set (RigidSubtree j)} (hV : IsOpen V) :
    IsOpen (piece j c '' V) := by
  refine ⟨fun m d ↦ ?_, by rintro ⟨_, _, h⟩; cases h⟩
  by_cases hm : m = j
  · subst hm
    by_cases hd : d = c
    · subst hd
      have heq : {x : RigidSubtree m | piece m d x ∈ piece m d '' V} = V := by
        ext x; simp only [mem_image, piece.injEq, heq_eq_eq, true_and, exists_eq_right,
            ofPred_mem_eq]
      rw [heq]; exact hV
    · have heq : {x : RigidSubtree m | piece m d x ∈ piece m c '' V} = ∅ := by
        ext x; simp only [mem_image, piece.injEq, Ne.symm hd, heq_eq_eq, false_and, and_false,
            exists_const, ofPred_false, mem_empty_iff_false]
      rw [heq]; exact isOpen_empty
  · have heq : {x : RigidSubtree m | piece m d x ∈ piece j c '' V} = ∅ := by
      ext x; simp only [mem_image, piece.injEq, Ne.symm hm, false_and, and_false, exists_const,
          ofPred_false, mem_empty_iff_false]
    rw [heq]; exact isOpen_empty

private theorem continuous_piece (j : ℕ) (c : Fin 3) : Continuous (piece j c) := by
  rw [continuous_def]
  intro U hU
  exact hU.1 j c

private theorem isOpenEmbedding_piece (j : ℕ) (c : Fin 3) : IsOpenEmbedding (piece j c) :=
  IsOpenEmbedding.of_continuous_injective_isOpenMap (continuous_piece j c)
    (fun _ _ h ↦ by injection h) (fun _ hV ↦ isOpen_piece_image j c hV)

private theorem piece_notMem_hood_succ (j : ℕ) (c : Fin 3) (x : RigidSubtree j) :
    piece j c x ∉ hood (j + 1) := by
  rintro (⟨_, h⟩ | ⟨_, h⟩)
  · exact Nat.not_succ_le_self j h
  · have := Nat.unpair_left_le j
    omega

/-- `Point` is Hausdorff. -/
theorem t2Space : T2Space Point := by
  refine ⟨fun x y hxy ↦ ?_⟩
  cases x with
  | apex =>
    cases y with
    | apex => exact (hxy rfl).elim
    | piece j c z =>
      refine ⟨hood (j + 1), piece j c '' univ, isOpen_hood (j + 1),
        isOpen_piece_image j c isOpen_univ, trivial, ⟨z, mem_univ _, rfl⟩, ?_⟩
      refine Set.disjoint_left.2 ?_
      rintro _ hp ⟨w, -, rfl⟩
      exact piece_notMem_hood_succ j c w hp
  | piece j c z =>
    cases y with
    | apex =>
      refine ⟨piece j c '' univ, hood (j + 1), isOpen_piece_image j c isOpen_univ,
        isOpen_hood (j + 1), ⟨z, mem_univ _, rfl⟩, trivial, ?_⟩
      refine Set.disjoint_left.2 ?_
      rintro _ ⟨w, -, rfl⟩ hp
      exact piece_notMem_hood_succ j c w hp
    | piece m d w =>
      by_cases hjm : j = m
      · subst hjm
        by_cases hcd : c = d
        · subst hcd
          have hzw : z ≠ w := fun h ↦ hxy (h ▸ rfl)
          obtain ⟨U, V, hUo, hVo, hzU, hwV, hUV⟩ := t2_separation hzw
          refine ⟨piece j c '' U, piece j c '' V, isOpen_piece_image j c hUo,
            isOpen_piece_image j c hVo, ⟨z, hzU, rfl⟩, ⟨w, hwV, rfl⟩, ?_⟩
          refine Set.disjoint_left.2 ?_
          rintro _ ⟨u, hu, rfl⟩ ⟨v, hv, heq⟩
          have huv : v = u := by injection heq
          exact Set.disjoint_left.1 hUV hu (huv ▸ hv)
        · refine ⟨piece j c '' univ, piece j d '' univ, isOpen_piece_image j c isOpen_univ,
            isOpen_piece_image j d isOpen_univ, ⟨z, mem_univ _, rfl⟩, ⟨w, mem_univ _, rfl⟩, ?_⟩
          refine Set.disjoint_left.2 ?_
          rintro _ ⟨_, -, rfl⟩ ⟨_, -, heq⟩
          have hdc : d = c := by injection heq
          exact hcd hdc.symm
      · refine ⟨piece j c '' univ, piece m d '' univ, isOpen_piece_image j c isOpen_univ,
          isOpen_piece_image m d isOpen_univ, ⟨z, mem_univ _, rfl⟩, ⟨w, mem_univ _, rfl⟩, ?_⟩
        refine Set.disjoint_left.2 ?_
        rintro _ ⟨_, -, rfl⟩ ⟨_, -, heq⟩
        have hmj : m = j := by injection heq
        exact hjm hmj.symm

/-- `Point` is not compact, since the third-colour pieces form an infinite discrete family. -/
theorem not_compactSpace : ¬CompactSpace Point := by
  intro hc
  let U : Option ℕ → Set Point
    | none => hood 0
    | some j => piece j 2 '' univ
  have hUo : ∀ i, IsOpen (U i) := by
    rintro (_ | j)
    · exact isOpen_hood 0
    · exact isOpen_piece_image j 2 isOpen_univ
  have hcov : (univ : Set Point) ⊆ ⋃ i, U i := by
    intro p _
    cases p with
    | apex => exact mem_iUnion.2 ⟨none, trivial⟩
    | piece j c x =>
      fin_cases c
      · exact mem_iUnion.2 ⟨none, Or.inl ⟨rfl, Nat.zero_le _⟩⟩
      · exact mem_iUnion.2 ⟨none, Or.inr ⟨rfl, Nat.zero_le _⟩⟩
      · exact mem_iUnion.2 ⟨some j, x, mem_univ _, rfl⟩
  obtain ⟨t, ht⟩ := hc.isCompact_univ.elim_finite_subcover U hUo hcov
  let N : ℕ := t.sup (fun o ↦ o.getD 0) + 1
  have hmem := ht (mem_univ (piece N 2 (RigidSubtree.root N)))
  obtain ⟨i, hi, hp⟩ := mem_iUnion₂.1 hmem
  cases i with
  | none =>
    simp only [hood, Fin.isValue, zero_le, and_true, image_univ, mem_ofPred_eq, Fin.reduceEq,
        or_self, U] at hp
  | some j =>
    obtain ⟨_, -, heq⟩ := hp
    have hNj : j = N := by injection heq
    have hjle : j ≤ t.sup (fun o ↦ o.getD 0) := Finset.le_sup (f := fun o : Option ℕ ↦ o.getD 0) hi
    omega

/-- `Point` is disconnected. -/
theorem not_connectedSpace : ¬PreconnectedSpace Point := by
  intro hc
  have hcl : IsClopen (hood 1) := ⟨isClosed_hood 1, isOpen_hood 1⟩
  have hsub : hood 1 = univ := hcl.eq_univ ⟨apex, trivial⟩
  have h0 : piece 0 2 (RigidSubtree.root 0) ∈ hood 1 := hsub.symm ▸ mem_univ _
  simp only [hood, Fin.isValue, mem_ofPred_eq, Fin.reduceEq, nonpos_iff_eq_zero, one_ne_zero,
      and_self, Nat.unpair_zero, Prod.fst_zero, or_self] at h0

private theorem homeomorph_image_connectedComponent {X : Type*} [TopologicalSpace X]
    (h : X ≃ₜ X) (p : X) : h '' connectedComponent p = connectedComponent (h p) := by
  apply Subset.antisymm
  · exact (isPreconnected_connectedComponent.image _
      h.continuous.continuousOn).subset_connectedComponent ⟨p, mem_connectedComponent, rfl⟩
  · intro q hq
    have hpre : h.symm '' connectedComponent (h p) ⊆ connectedComponent p :=
      (isPreconnected_connectedComponent.image _
        h.symm.continuous.continuousOn).subset_connectedComponent
        ⟨h p, mem_connectedComponent, h.symm_apply_apply p⟩
    exact ⟨h.symm q, hpre ⟨q, hq, rfl⟩, h.apply_symm_apply q⟩

private theorem connectedComponent_apex : connectedComponent apex = {apex} := by
  apply Subset.antisymm _ (singleton_subset_iff.2 mem_connectedComponent)
  intro p hp
  cases p with
  | apex => rfl
  | piece j c x =>
    have hcl : IsClopen (hood (j + 1)) := ⟨isClosed_hood (j + 1), isOpen_hood (j + 1)⟩
    have hsub : connectedComponent apex ⊆ hood (j + 1) := hcl.connectedComponent_subset trivial
    exact (piece_notMem_hood_succ j c x (hsub hp)).elim

private theorem connectedComponent_piece (j : ℕ) (c : Fin 3) (x : RigidSubtree j) :
    connectedComponent (piece j c x) = piece j c '' univ := by
  apply Subset.antisymm
  · have hcl : IsClopen (piece j c '' univ) := by
      refine ⟨?_, isOpen_piece_image j c isOpen_univ⟩
      rw [← isOpen_compl_iff]
      refine ⟨fun m d ↦ ?_, fun _ ↦ ⟨j + 1, ?_⟩⟩
      · by_cases hm : m = j
        · subst hm
          by_cases hd : d = c
          · subst hd
            have heq : {z : RigidSubtree m | piece m d z ∈ (piece m d '' univ)ᶜ} = ∅ := by
              ext z; simp only [image_univ, mem_compl_iff, mem_range, piece.injEq, heq_eq_eq,
                  true_and, exists_eq, not_true_eq_false, ofPred_false, mem_empty_iff_false]
            rw [heq]; exact isOpen_empty
          · have heq : {z : RigidSubtree m | piece m d z ∈ (piece m c '' univ)ᶜ} = univ := by
              ext z; simp only [image_univ, mem_compl_iff, mem_range, piece.injEq, Ne.symm hd,
                  heq_eq_eq, false_and, and_false, exists_const, not_false_eq_true, ofPred_true,
                  mem_univ]
            rw [heq]; exact isOpen_univ
        · have heq : {z : RigidSubtree m | piece m d z ∈ (piece j c '' univ)ᶜ} = univ := by
            ext z; simp only [image_univ, mem_compl_iff, mem_range, piece.injEq, Ne.symm hm,
                false_and, exists_const, not_false_eq_true, ofPred_true, mem_univ]
          rw [heq]; exact isOpen_univ
      · rintro (_ | ⟨m, d, z⟩) hp ⟨_, -, heq⟩
        · cases heq
        · have hjm : j = m := by injection heq
          exact piece_notMem_hood_succ m d z (hjm ▸ hp)
    exact hcl.connectedComponent_subset ⟨x, mem_univ _, rfl⟩
  · exact (isPreconnected_univ.image _
      (continuous_piece j c).continuousOn).subset_connectedComponent ⟨x, mem_univ _, rfl⟩

private theorem homeomorph_apex (h : Point ≃ₜ Point) : h apex = apex := by
  by_contra hne
  cases hx : h apex with
  | apex => exact hne hx
  | piece j c x =>
    have himg := homeomorph_image_connectedComponent h apex
    rw [connectedComponent_apex, hx, connectedComponent_piece, image_singleton, hx] at himg
    obtain ⟨y, hy⟩ := exists_ne x
    have hmem : piece j c y ∈ ({piece j c x} : Set Point) :=
      himg.symm ▸ ⟨y, mem_univ _, rfl⟩
    exact hy (by injection mem_singleton_iff.1 hmem)

/-- `Point` has the homeomorphism fixed-point property (`apex` is fixed by every homeomorphism). -/
theorem homeomorphismFixedPointProperty : HomeomorphismFixedPointProperty Point :=
  ⟨fun h ↦ ⟨apex, homeomorph_apex h⟩⟩

private theorem homeomorph_piece_action (h : Point ≃ₜ Point) (j : ℕ) (c : Fin 3) :
    ∃ d : Fin 3, ∀ x : RigidSubtree j, h (piece j c x) = piece j d x := by
  have hx0 : h (piece j c (RigidSubtree.root j)) ≠ apex := fun heq ↦ by
    have := h.injective (heq.trans (homeomorph_apex h).symm)
    cases this
  cases hval : h (piece j c (RigidSubtree.root j)) with
  | apex => exact (hx0 hval).elim
  | piece m d y =>
    have himg : h '' (piece j c '' univ) = piece m d '' univ := by
      have := homeomorph_image_connectedComponent h (piece j c (RigidSubtree.root j))
      rwa [connectedComponent_piece, hval, connectedComponent_piece] at this
    have hmem : ∀ x : RigidSubtree j, ∃ z : RigidSubtree m, h (piece j c x) = piece m d z := by
      intro x
      have : h (piece j c x) ∈ piece m d '' univ :=
        himg ▸ ⟨piece j c x, ⟨x, mem_univ _, rfl⟩, rfl⟩
      obtain ⟨z, -, hz⟩ := this
      exact ⟨z, hz.symm⟩
    have hmem_inv : ∀ z : RigidSubtree m,
        ∃ x : RigidSubtree j, h.symm (piece m d z) = piece j c x := by
      intro z
      have hz : piece m d z ∈ h '' (piece j c '' univ) := himg.symm ▸ ⟨z, mem_univ _, rfl⟩
      obtain ⟨p, ⟨x, -, rfl⟩, hp⟩ := hz
      exact ⟨x, by simpa [hp] using h.symm_apply_apply (piece j c x)⟩
    choose f hf using hmem
    choose g hg using hmem_inv
    let e : RigidSubtree j ≃ₜ RigidSubtree m :=
      { toFun := f
        invFun := g
        left_inv := fun x ↦ by
          have : piece j c (g (f x)) = piece j c x := by
            rw [← hg (f x), ← hf x, h.symm_apply_apply]
          injection this
        right_inv := fun z ↦ by
          have : piece m d (f (g z)) = piece m d z := by
            rw [← hf (g z), ← hg z, h.apply_symm_apply]
          injection this
        continuous_toFun := (isOpenEmbedding_piece m d).isInducing.continuous_iff.2
          (by simpa [Function.comp_def, hf] using h.continuous.comp (continuous_piece j c))
        continuous_invFun := (isOpenEmbedding_piece j c).isInducing.continuous_iff.2
          (by simpa [Function.comp_def, hg] using h.symm.continuous.comp (continuous_piece m d)) }
    have hjm : j = m := RigidSubtree.homeomorph_eq e
    subst hjm
    have hid : e = Homeomorph.refl (RigidSubtree j) := (RigidSubtree.rigidSpace j).out e
    refine ⟨d, fun x ↦ ?_⟩
    have hfx : f x = x := congrArg (fun k : RigidSubtree j ≃ₜ RigidSubtree j ↦ k x) hid
    simpa only [hfx] using hf x

private noncomputable def actionPerm (h : Point ≃ₜ Point) (j : ℕ) : Equiv.Perm (Fin 3) :=
  Equiv.ofBijective (fun c ↦ (homeomorph_piece_action h j c).choose)
    ((Finite.injective_iff_bijective).1 fun c₁ c₂ heq ↦ by
      have h1 := (homeomorph_piece_action h j c₁).choose_spec (RigidSubtree.root j)
      have h2 := (homeomorph_piece_action h j c₂).choose_spec (RigidSubtree.root j)
      have h3 : h (piece j c₁ (RigidSubtree.root j)) = h (piece j c₂ (RigidSubtree.root j)) := by
        rw [h1, h2, heq]
      have h4 := h.injective h3
      injection h4)

private theorem actionPerm_spec (h : Point ≃ₜ Point) (j : ℕ) (c : Fin 3) (x : RigidSubtree j) :
    h (piece j c x) = piece j (actionPerm h j c) x :=
  (homeomorph_piece_action h j c).choose_spec x

private theorem homeomorph_iterate_six (h : Point ≃ₜ Point) : (h : Point → Point)^[6] = id := by
  have hpow : ∀ (k : ℕ) (j : ℕ) (c : Fin 3) (x : RigidSubtree j),
      (h : Point → Point)^[k] (piece j c x) = piece j (((actionPerm h j) ^ k) c) x := by
    intro k
    induction k with
    | zero => intro j c x; rfl
    | succ k ih =>
      intro j c x
      rw [Function.iterate_succ_apply', pow_succ', ih, actionPerm_spec]
      rfl
  funext p
  cases p with
  | apex =>
    change (h : Point → Point)^[6] apex = apex
    induction (6 : ℕ) with
    | zero => rfl
    | succ k ih => rw [Function.iterate_succ_apply', ih, homeomorph_apex]
  | piece j c x =>
    rw [hpow]
    have h6 : (actionPerm h j) ^ 6 = 1 := by
      have hdvd : orderOf (actionPerm h j) ∣ Fintype.card (Equiv.Perm (Fin 3)) := orderOf_dvd_card
      have hcard : Fintype.card (Equiv.Perm (Fin 3)) = 6 := by decide
      rw [hcard] at hdvd
      exact orderOf_dvd_iff_pow_eq_one.1 hdvd
    rw [h6]; rfl

/-- Every homeomorphism of `Point` has order dividing `6`, so the group is torsion. -/
theorem torsionHomeomorphismGroup : TorsionHomeomorphismGroup Point :=
  ⟨fun h ↦ ⟨6, by norm_num, homeomorph_iterate_six h⟩⟩

/-! ### Transpositions on a single triple -/

private def flipFun (j : ℕ) (a b : Fin 3) : Point → Point
  | apex => apex
  | piece m c x => if m = j then piece m (Equiv.swap a b c) x else piece m c x

private theorem flipFun_involutive (j : ℕ) (a b : Fin 3) : Involutive (flipFun j a b) := by
  intro p
  cases p with
  | apex => rfl
  | piece m c x =>
    simp only [flipFun]
    split_ifs with h <;> simp [h]

private theorem continuous_flipFun (j : ℕ) (a b : Fin 3) : Continuous (flipFun j a b) := by
  rw [continuous_def]
  intro U hU
  refine ⟨fun m c ↦ ?_, fun ha ↦ ?_⟩
  · change IsOpen {x : RigidSubtree m | flipFun j a b (piece m c x) ∈ U}
    simp only [flipFun]
    split_ifs
    · exact hU.1 m (Equiv.swap a b c)
    · exact hU.1 m c
  · obtain ⟨N, hN⟩ := hU.2 ha
    refine ⟨max N (j + 1), fun p hp ↦ ?_⟩
    cases p with
    | apex => exact hN trivial
    | piece m c x =>
      have hne : m ≠ j := by
        rintro rfl
        exact piece_notMem_hood_succ m c x (hood_anti (le_max_right ..) hp)
      change flipFun j a b (piece m c x) ∈ U
      simp only [flipFun, hne, ↓reduceIte]
      exact hN (hood_anti (le_max_left ..) hp)

private def flip (j : ℕ) (a b : Fin 3) : Point ≃ₜ Point where
  toFun := flipFun j a b
  invFun := flipFun j a b
  left_inv := flipFun_involutive j a b
  right_inv := flipFun_involutive j a b
  continuous_toFun := continuous_flipFun j a b
  continuous_invFun := continuous_flipFun j a b

/-- The homeomorphism group of `Point` is non-abelian. -/
theorem not_abelianHomeomorphismGroup : ¬AbelianHomeomorphismGroup Point := by
  intro hab
  have hcomm := hab.out (flip 0 0 1) (flip 0 1 2)
  have hpt := congrArg (fun f : Point ≃ₜ Point ↦ f (piece 0 0 (RigidSubtree.root 0))) hcomm
  change flipFun 0 1 2 (flipFun 0 0 1 (piece 0 0 (RigidSubtree.root 0))) =
    flipFun 0 0 1 (flipFun 0 1 2 (piece 0 0 (RigidSubtree.root 0))) at hpt
  simp only [flipFun, ↓reduceIte] at hpt
  have hc : (Equiv.swap (1 : Fin 3) 2 (Equiv.swap 0 1 0)) =
      (Equiv.swap (0 : Fin 3) 1 (Equiv.swap 1 2 0)) := by
    injection hpt
  revert hc; decide

private def swapPairFun (s : ℕ → Bool) : Point → Point
  | apex => apex
  | piece j c x =>
    if j.unpair.2 = 0 ∧ s j.unpair.1 then piece j (Equiv.swap 0 1 c) x else piece j c x

private theorem swapPairFun_involutive (s : ℕ → Bool) : Involutive (swapPairFun s) := by
  intro p
  cases p with
  | apex => rfl
  | piece j c x =>
    simp only [swapPairFun]
    split_ifs with h <;> simp [h]

private theorem continuous_swapPairFun (s : ℕ → Bool) : Continuous (swapPairFun s) := by
  rw [continuous_def]
  intro U hU
  refine ⟨fun j c ↦ ?_, fun ha ↦ ?_⟩
  · change IsOpen {x : RigidSubtree j | swapPairFun s (piece j c x) ∈ U}
    simp only [swapPairFun]
    split_ifs
    · exact hU.1 j (Equiv.swap 0 1 c)
    · exact hU.1 j c
  · obtain ⟨N, hN⟩ := hU.2 ha
    refine ⟨Nat.pair N 0 + 1, fun p hp ↦ ?_⟩
    cases p with
    | apex => exact hN trivial
    | piece j c x =>
      change swapPairFun s (piece j c x) ∈ U
      simp only [swapPairFun]
      split_ifs with hcond
      · rcases hp with ⟨rfl, hj⟩ | ⟨rfl, hj⟩
        · apply hN; right; refine ⟨by decide, ?_⟩
          by_contra hlt
          push Not at hlt
          have hpair : j = Nat.pair j.unpair.1 0 := by
            conv_lhs => rw [← Nat.pair_unpair j, hcond.1]
          have hle : Nat.pair j.unpair.1 0 ≤ Nat.pair N 0 := by
            simp only [Nat.pair]
            split_ifs <;> nlinarith
          omega
        · apply hN; left; refine ⟨by decide, ?_⟩
          have hNle : N ≤ Nat.pair N 0 + 1 := (Nat.left_le_pair N 0).trans (Nat.le_succ _)
          exact (hNle.trans hj).trans (Nat.unpair_left_le j)
      · have hNle : N ≤ Nat.pair N 0 + 1 := (Nat.left_le_pair N 0).trans (Nat.le_succ _)
        exact hN (hood_anti hNle hp)

private def swapPairHomeo (s : ℕ → Bool) : Point ≃ₜ Point where
  toFun := swapPairFun s
  invFun := swapPairFun s
  left_inv := swapPairFun_involutive s
  right_inv := swapPairFun_involutive s
  continuous_toFun := continuous_swapPairFun s
  continuous_invFun := continuous_swapPairFun s

/-- The homeomorphism group of `Point` is uncountable. -/
theorem not_countableHomeomorphismGroup : ¬CountableHomeomorphismGroup Point := by
  intro h
  have : Countable (Point ≃ₜ Point) := h.out
  have hinj : Injective swapPairHomeo := by
    intro s t hst
    funext n
    let j := Nat.pair n 0
    have hpt := congrArg (fun f : Point ≃ₜ Point ↦ f (piece j 0 (RigidSubtree.root j))) hst
    change swapPairFun s (piece j 0 (RigidSubtree.root j)) =
      swapPairFun t (piece j 0 (RigidSubtree.root j)) at hpt
    simp only [swapPairFun, j, Nat.unpair_pair, true_and] at hpt
    cases hs : s n <;> cases ht : t n <;> simp [hs, ht] at hpt ⊢
  have : Countable (ℕ → Bool) := hinj.countable
  obtain ⟨f, hf⟩ := exists_surjective_nat (ℕ → Bool)
  let g : ℕ → Bool := fun n ↦ !(f n n)
  obtain ⟨n, hn⟩ := hf g
  have hnn := congrFun hn n
  cases hfn : f n n <;> simp [g, hfn] at hnn

/-! ### Failure of compact-open continuity of composition -/

private theorem compact_finite_pieces {K : Set Point} (hK : IsCompact K) (ha : apex ∉ K) :
    ∃ N : ℕ, ∀ j ≥ N, ∀ c x, piece j c x ∉ K := by
  let U : ℕ × Fin 3 → Set Point := fun p ↦ piece p.1 p.2 '' univ
  have hUo : ∀ p, IsOpen (U p) := fun p ↦ isOpen_piece_image p.1 p.2 isOpen_univ
  have hcov : K ⊆ ⋃ p, U p := by
    intro y hy
    cases y with
    | apex => exact (ha hy).elim
    | piece j c x => exact mem_iUnion.2 ⟨(j, c), x, mem_univ _, rfl⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover U hUo hcov
  refine ⟨t.sup Prod.fst + 1, fun j hj c x hmem ↦ ?_⟩
  obtain ⟨p, hp, ⟨_, -, heq⟩⟩ := mem_iUnion₂.1 (ht hmem)
  have hjp : p.1 = j := by injection heq
  have hle : p.1 ≤ t.sup Prod.fst := Finset.le_sup (f := Prod.fst) hp
  omega

private def along : Filter (ℕ × ℕ) := (atTop : Filter ℕ).curry atTop

private def step (a b : Fin 3) (v : ℕ × ℕ) : Point ≃ₜ Point :=
  flip (Nat.pair v.1 v.2) a b

private theorem first_maps {K U : Set Point} (hK : IsCompact K) (hU : IsOpen U) (hKU : K ⊆ U) :
    ∀ᶠ v in along, MapsTo (step 0 1 v) K U := by
  apply eventually_curry_iff.mpr
  by_cases ha : apex ∈ K
  · obtain ⟨N, hN⟩ := hU.2 (hKU ha)
    filter_upwards [eventually_ge_atTop N] with n hn
    apply Eventually.of_forall
    intro k x hx
    cases x with
    | apex => exact hKU hx
    | piece m c z =>
      change flipFun (Nat.pair n k) 0 1 (piece m c z) ∈ U
      simp only [flipFun]
      split_ifs with hm
      · subst hm
        fin_cases c
        · exact hN (Or.inr ⟨by decide, by simpa using hn⟩)
        · exact hN (Or.inl ⟨by decide, hn.trans (Nat.left_le_pair ..)⟩)
        · exact hKU hx
      · exact hKU hx
  · obtain ⟨N, hN⟩ := compact_finite_pieces hK ha
    filter_upwards [eventually_ge_atTop N] with n hn
    apply Eventually.of_forall
    intro k x hx
    cases x with
    | apex => exact (ha hx).elim
    | piece m c z =>
      change flipFun (Nat.pair n k) 0 1 (piece m c z) ∈ U
      have hne : m ≠ Nat.pair n k := fun hm ↦
        hN m (hm ▸ hn.trans (Nat.left_le_pair ..)) c z hx
      simp only [flipFun, hne, ↓reduceIte]
      exact hKU hx

private theorem second_maps {K U : Set Point} (hK : IsCompact K) (hKU : K ⊆ U) :
    ∀ᶠ v in along, MapsTo (step 1 2 v) K U := by
  apply eventually_curry_iff.mpr
  apply Eventually.of_forall
  intro n
  obtain ⟨N, hN⟩ := compact_finite_pieces (hK.diff (isOpen_hood (n + 1))) (fun h ↦ h.2 trivial)
  filter_upwards [eventually_ge_atTop N] with k hk x hx
  cases x with
  | apex => exact hKU hx
  | piece m c z =>
    change flipFun (Nat.pair n k) 1 2 (piece m c z) ∈ U
    by_cases hm : m = Nat.pair n k
    · subst hm
      by_cases hxn : piece (Nat.pair n k) c z ∈ hood (n + 1)
      · have hc0 : c = 0 := by
          rcases hxn with ⟨rfl, _⟩ | ⟨rfl, h⟩
          · rfl
          · simp only [Nat.unpair_pair, add_le_iff_nonpos_right, nonpos_iff_eq_zero,
              one_ne_zero] at h
        subst hc0
        simp only [flipFun, ↓reduceIte]
        exact hKU hx
      · exact (hN (Nat.pair n k) (hk.trans (Nat.right_le_pair ..)) c z ⟨hx, hxn⟩).elim
    · simp only [flipFun, hm, ↓reduceIte]
      exact hKU hx

private def sequence : Set Point :=
  insert apex (range fun i ↦ piece i 0 (RigidSubtree.root i))

private theorem sequence_compact : IsCompact sequence := by
  have conv : Tendsto (fun i ↦ piece i 0 (RigidSubtree.root i)) atTop (𝓝 apex) := by
    apply tendsto_nhds.mpr
    intro U hU hp
    obtain ⟨N, hN⟩ := hU.2 hp
    filter_upwards [eventually_ge_atTop N] with i hi
    exact hN (Or.inl ⟨rfl, hi⟩)
  exact conv.isCompact_insert_range

/-- Composition is discontinuous in the compact-open topology on `Homeo(Point)`. -/
theorem not_compactOpenHomeoGroup : ¬CompactOpenHomeoGroup Point := by
  intro h
  let : TopologicalSpace (Point ≃ₜ Point) := compactOpenHomeoTopology Point
  have induced : IsInducing (fun f : Point ≃ₜ Point ↦ f.toContinuousMap) := .induced _
  have h1 : Tendsto (step 0 1) along (𝓝 (Homeomorph.refl Point)) :=
    induced.tendsto_nhds_iff.mpr (ContinuousMap.tendsto_nhds_compactOpen.mpr
      fun _ hK _ hU hKU ↦ first_maps hK hU hKU)
  have h2 : Tendsto (step 1 2) along (𝓝 (Homeomorph.refl Point)) :=
    induced.tendsto_nhds_iff.mpr (ContinuousMap.tendsto_nhds_compactOpen.mpr
      fun _ hK _ _ hKU ↦ second_maps hK hKU)
  have hc := h.continuous_comp.continuousAt.tendsto.comp (h1.prodMk_nhds h2)
  have ev := ContinuousMap.tendsto_nhds_compactOpen.mp (induced.tendsto_nhds_iff.mp hc)
    sequence sequence_compact (hood 0) (isOpen_hood 0)
    (by rintro x (rfl | ⟨i, rfl⟩); exacts [trivial, Or.inl ⟨rfl, Nat.zero_le _⟩])
  obtain ⟨n, hn⟩ := (eventually_curry_iff.mp ev).exists
  obtain ⟨k, hk⟩ := hn.exists
  have bad := hk (x := piece (Nat.pair n k) 0 (RigidSubtree.root (Nat.pair n k)))
    (Or.inr ⟨Nat.pair n k, rfl⟩)
  change flipFun (Nat.pair n k) 1 2 (flipFun (Nat.pair n k) 0 1
    (piece (Nat.pair n k) 0 (RigidSubtree.root (Nat.pair n k)))) ∈ hood 0 at bad
  simp only [flipFun, ↓reduceIte, Equiv.swap_apply_left, hood, mem_ofPred_eq] at bad
  rcases bad with ⟨h0, _⟩ | ⟨h1, _⟩
  · revert h0; decide
  · revert h1; decide

/-! ### Doubled space `Bool × Point` without the homeomorphism fixed-point property -/

/-- Two disjoint copies of `Point`: still Hausdorff, torsion, and non-compact-open,
but lacking the homeomorphism fixed-point property. -/
abbrev DoublePoint : Type := Bool × Point

/-- `DoublePoint` is Hausdorff. -/
theorem double_t2Space : T2Space DoublePoint :=
  let : T2Space Point := t2Space
  inferInstance

/-- `DoublePoint` fails the homeomorphism fixed-point property. -/
theorem double_not_hfpp : ¬HomeomorphismFixedPointProperty DoublePoint := by
  intro hfpp
  let boolSwap : Bool ≃ₜ Bool :=
    { toFun := (!·)
      invFun := (!·)
      left_inv := Bool.not_not
      right_inv := Bool.not_not
      continuous_toFun := continuous_of_discreteTopology
      continuous_invFun := continuous_of_discreteTopology }
  let swapCopy : DoublePoint ≃ₜ DoublePoint := boolSwap.prodCongr (Homeomorph.refl Point)
  obtain ⟨⟨b, x⟩, hb⟩ := hfpp.out swapCopy
  have : (!b) = b := congrArg Prod.fst hb
  cases b <;> simp at this

private theorem connectedComponent_bool (b : Bool) : connectedComponent b = {b} := by
  apply Subset.antisymm _ (singleton_subset_iff.2 mem_connectedComponent)
  exact (isClopen_discrete {b}).connectedComponent_subset (mem_singleton b)

private theorem double_homeomorph_apex (h : DoublePoint ≃ₜ DoublePoint) (b : Bool) :
    ∃ c : Bool, h (b, apex) = (c, apex) := by
  by_contra hnot
  cases hval : h (b, apex) with
  | mk c p =>
    cases p with
    | apex => exact hnot ⟨c, hval⟩
    | piece j d x =>
      have hcc_b : connectedComponent (b, apex) = {(b, apex)} := by
        rw [connectedComponent_prod, connectedComponent_bool, connectedComponent_apex]
        ext ⟨b', p'⟩; simp
      have hcc_p : connectedComponent (c, piece j d x) = {c} ×ˢ (piece j d '' univ) := by
        rw [connectedComponent_prod, connectedComponent_bool, connectedComponent_piece]
      have himg := homeomorph_image_connectedComponent h (b, apex)
      rw [hcc_b, hval, hcc_p, image_singleton, hval] at himg
      obtain ⟨y, hy⟩ := exists_ne x
      have hmem : (c, piece j d y) ∈ ({(c, piece j d x)} : Set DoublePoint) :=
        himg.symm ▸ ⟨rfl, y, mem_univ _, rfl⟩
      have heq := congrArg Prod.snd (mem_singleton_iff.1 hmem)
      exact hy (by injection heq)

/-- Every homeomorphism of `DoublePoint` has order dividing `720`. -/
theorem double_torsionHomeomorphismGroup : TorsionHomeomorphismGroup DoublePoint := by
  refine ⟨fun h ↦ ?_⟩
  have hpiece : ∀ (b : Bool) (j : ℕ) (c : Fin 3),
      ∃ (b' : Bool) (d : Fin 3), ∀ x : RigidSubtree j, h (b, piece j c x) = (b', piece j d x) := by
    intro b j c
    have hcc : ∀ (b₀ : Bool) (j₀ : ℕ) (c₀ : Fin 3) (x₀ : RigidSubtree j₀),
        connectedComponent (b₀, piece j₀ c₀ x₀) = {b₀} ×ˢ (piece j₀ c₀ '' univ) := by
      intro b₀ j₀ c₀ x₀
      rw [connectedComponent_prod, connectedComponent_bool, connectedComponent_piece]
    cases hval : h (b, piece j c (RigidSubtree.root j)) with
    | mk b' p =>
      cases p with
      | apex =>
        exfalso
        obtain ⟨b₀, hb₀⟩ := double_homeomorph_apex h.symm b'
        have := congrArg h hb₀
        rw [h.apply_symm_apply, ← hval] at this
        have h2 := h.injective this.symm
        cases congrArg Prod.snd h2
      | piece m d y =>
        have himg := homeomorph_image_connectedComponent h (b, piece j c (RigidSubtree.root j))
        rw [hcc, hval, hcc] at himg
        have hmem : ∀ x : RigidSubtree j,
            ∃ z : RigidSubtree m, h (b, piece j c x) = (b', piece m d z) := by
          intro x
          have : h (b, piece j c x) ∈ {b'} ×ˢ (piece m d '' univ) :=
            himg ▸ ⟨(b, piece j c x), ⟨rfl, x, mem_univ _, rfl⟩, rfl⟩
          obtain ⟨hb', z, -, hz⟩ := this
          exact ⟨z, Prod.ext hb' hz.symm⟩
        have hmem_inv : ∀ z : RigidSubtree m,
            ∃ x : RigidSubtree j, h.symm (b', piece m d z) = (b, piece j c x) := by
          intro z
          have : (b', piece m d z) ∈ h '' ({b} ×ˢ (piece j c '' univ)) :=
            himg.symm ▸ ⟨rfl, z, mem_univ _, rfl⟩
          obtain ⟨q, ⟨hbq, x, -, hxq⟩, hq⟩ := this
          have hqeq : q = (b, piece j c x) := Prod.ext hbq hxq.symm
          exact ⟨x, by rw [← hq, h.symm_apply_apply, hqeq]⟩
        choose f hf using hmem
        choose g hg using hmem_inv
        let emb (b₀ : Bool) (j₀ : ℕ) (c₀ : Fin 3) : RigidSubtree j₀ → DoublePoint :=
          fun x ↦ (b₀, piece j₀ c₀ x)
        have hemb : ∀ b₀ j₀ c₀, IsOpenEmbedding (emb b₀ j₀ c₀) := fun b₀ j₀ c₀ ↦
          IsOpenEmbedding.of_continuous_injective_isOpenMap
            (continuous_const.prodMk (continuous_piece j₀ c₀))
            (fun _ _ heq ↦ by have := congrArg Prod.snd heq; injection this)
            (fun U hU ↦ by
              have : emb b₀ j₀ c₀ '' U = {b₀} ×ˢ (piece j₀ c₀ '' U) := by
                ext ⟨b', p'⟩
                simp only [emb, mem_image, mem_prod, mem_singleton_iff]
                constructor
                · rintro ⟨x, hx, hEq⟩
                  exact ⟨(congrArg Prod.fst hEq).symm, x, hx, congrArg Prod.snd hEq⟩
                · rintro ⟨rfl, x, hx, rfl⟩
                  exact ⟨x, hx, rfl⟩
              rw [this]
              exact (isOpen_discrete {b₀}).prod (isOpen_piece_image j₀ c₀ hU))
        let e : RigidSubtree j ≃ₜ RigidSubtree m :=
          { toFun := f
            invFun := g
            left_inv := fun x ↦ by
              have := (hg (f x)).symm.trans (by rw [← hf x, h.symm_apply_apply])
              have h2 := congrArg Prod.snd this; injection h2
            right_inv := fun z ↦ by
              have := (hf (g z)).symm.trans (by rw [← hg z, h.apply_symm_apply])
              have h2 := congrArg Prod.snd this; injection h2
            continuous_toFun := (hemb b' m d).isInducing.continuous_iff.2
              (by simpa [Function.comp_def, emb, hf] using
                h.continuous.comp (hemb b j c).continuous)
            continuous_invFun := (hemb b j c).isInducing.continuous_iff.2
              (by simpa [Function.comp_def, emb, hg] using
                h.symm.continuous.comp (hemb b' m d).continuous) }
        have hjm : j = m := RigidSubtree.homeomorph_eq e
        subst hjm
        have hid : e = Homeomorph.refl (RigidSubtree j) := (RigidSubtree.rigidSpace j).out e
        refine ⟨b', d, fun x ↦ ?_⟩
        have hfx : f x = x := congrArg (fun k : RigidSubtree j ≃ₜ RigidSubtree j ↦ k x) hid
        simpa only [hfx] using hf x
  let permA : Equiv.Perm Bool :=
    Equiv.ofBijective (fun b ↦ (double_homeomorph_apex h b).choose)
      ((Finite.injective_iff_bijective).1 fun b₁ b₂ heq ↦ by
        have h1 := (double_homeomorph_apex h b₁).choose_spec
        have h2 := (double_homeomorph_apex h b₂).choose_spec
        have h3 : h (b₁, apex) = h (b₂, apex) := by rw [h1, h2, heq]
        exact congrArg Prod.fst (h.injective h3))
  let permP (j : ℕ) : Equiv.Perm (Bool × Fin 3) :=
    Equiv.ofBijective
      (fun bc ↦ ((hpiece bc.1 j bc.2).choose, (hpiece bc.1 j bc.2).choose_spec.choose))
      ((Finite.injective_iff_bijective).1 fun bc₁ bc₂ heq ↦ by
        have h1 := (hpiece bc₁.1 j bc₁.2).choose_spec.choose_spec (RigidSubtree.root j)
        have h2 := (hpiece bc₂.1 j bc₂.2).choose_spec.choose_spec (RigidSubtree.root j)
        have hb : (hpiece bc₁.1 j bc₁.2).choose = (hpiece bc₂.1 j bc₂.2).choose :=
          congrArg Prod.fst heq
        have hd : (hpiece bc₁.1 j bc₁.2).choose_spec.choose =
            (hpiece bc₂.1 j bc₂.2).choose_spec.choose := congrArg Prod.snd heq
        have h3 : h (bc₁.1, piece j bc₁.2 (RigidSubtree.root j)) =
            h (bc₂.1, piece j bc₂.2 (RigidSubtree.root j)) :=
          h1.trans ((Prod.ext hb (by rw [hd])).trans h2.symm)
        have h4 := h.injective h3
        have hbf : bc₁.1 = bc₂.1 := congrArg (Prod.fst : DoublePoint → Bool) h4
        have hcs : piece j bc₁.2 (RigidSubtree.root j) = piece j bc₂.2 (RigidSubtree.root j) :=
          congrArg (Prod.snd : DoublePoint → Point) h4
        have hcf : bc₁.2 = bc₂.2 := by injection hcs
        exact Prod.ext hbf hcf)
  refine ⟨720, by norm_num, ?_⟩
  have hpowA : ∀ k b, (h : DoublePoint → DoublePoint)^[k] (b, apex) = ((permA ^ k) b, apex) := by
    intro k; induction k with
    | zero => intro b; rfl
    | succ k ih =>
      intro b; rw [Function.iterate_succ_apply', pow_succ', ih]
      exact (double_homeomorph_apex h _).choose_spec
  have hpowP : ∀ k j bc x,
      (h : DoublePoint → DoublePoint)^[k] (bc.1, piece j bc.2 x) =
        (((permP j ^ k) bc).1, piece j ((permP j ^ k) bc).2 x) := by
    intro k; induction k with
    | zero => intro j bc x; rfl
    | succ k ih =>
      intro j bc x; rw [Function.iterate_succ_apply', pow_succ', ih]
      exact (hpiece _ j _).choose_spec.choose_spec x
  funext ⟨b, p⟩
  cases p with
  | apex =>
    rw [hpowA]
    have hdvd : orderOf permA ∣ 720 := by
      have : orderOf permA ∣ Fintype.card (Equiv.Perm Bool) := orderOf_dvd_card
      exact this.trans (by decide)
    rw [orderOf_dvd_iff_pow_eq_one.1 hdvd]; rfl
  | piece j c x =>
    rw [hpowP (bc := (b, c))]
    have hdvd : orderOf (permP j) ∣ 720 := by
      have : orderOf (permP j) ∣ Fintype.card (Equiv.Perm (Bool × Fin 3)) := orderOf_dvd_card
      have hcard : Fintype.card (Equiv.Perm (Bool × Fin 3)) = 720 := by
        rw [Fintype.card_perm, Fintype.card_prod, Fintype.card_bool, Fintype.card_fin]
        norm_num
      rwa [hcard] at this
    rw [orderOf_dvd_iff_pow_eq_one.1 hdvd]; rfl

/-- Composition also fails to be continuous on `Homeo(DoublePoint)` in the compact-open topology. -/
theorem double_not_compactOpenHomeoGroup : ¬CompactOpenHomeoGroup DoublePoint := by
  intro h
  let lift (f : Point ≃ₜ Point) : DoublePoint ≃ₜ DoublePoint :=
    (Homeomorph.refl Bool).prodCongr f
  let : TopologicalSpace (DoublePoint ≃ₜ DoublePoint) := compactOpenHomeoTopology DoublePoint
  have induced : IsInducing (fun f : DoublePoint ≃ₜ DoublePoint ↦ f.toContinuousMap) := .induced _
  have hlift_tendsto : ∀ {a b : Fin 3},
      (∀ K U, IsCompact K → IsOpen U → K ⊆ U → ∀ᶠ v in along, MapsTo (step a b v) K U) →
      Tendsto (fun v ↦ lift (step a b v)) along (𝓝 (Homeomorph.refl DoublePoint)) := by
    intro a b hmaps
    rw [induced.tendsto_nhds_iff, ContinuousMap.tendsto_nhds_compactOpen]
    intro K hK U hU hKU
    let Kb (d : Bool) : Set Point := Prod.snd '' (K ∩ ({d} ×ˢ univ))
    let Ub (d : Bool) : Set Point := {p | (d, p) ∈ U}
    have hKb : ∀ d, IsCompact (Kb d) := fun d ↦
      (hK.inter_right ((isClosed_discrete {d}).prod isClosed_univ)).image continuous_snd
    have hUb : ∀ d, IsOpen (Ub d) := fun d ↦ hU.preimage (continuous_const.prodMk continuous_id)
    have hKUb : ∀ d, Kb d ⊆ Ub d := by
      rintro d _ ⟨⟨d', p⟩, ⟨hpK, rfl, -⟩, rfl⟩
      exact hKU hpK
    have hf := hmaps (Kb false) (Ub false) (hKb false) (hUb false) (hKUb false)
    have ht := hmaps (Kb true) (Ub true) (hKb true) (hUb true) (hKUb true)
    filter_upwards [hf, ht] with v hfv htv ⟨d, p⟩ hdp
    cases d
    · exact hfv ⟨(false, p), ⟨hdp, rfl, trivial⟩, rfl⟩
    · exact htv ⟨(true, p), ⟨hdp, rfl, trivial⟩, rfl⟩
  have h1 := hlift_tendsto (a := 0) (b := 1) (fun _ _ hK hU hKU ↦ first_maps hK hU hKU)
  have h2 := hlift_tendsto (a := 1) (b := 2) (fun _ _ hK _ hKU ↦ second_maps hK hKU)
  have hc := h.continuous_comp.continuousAt.tendsto.comp (h1.prodMk_nhds h2)
  have ev := ContinuousMap.tendsto_nhds_compactOpen.mp (induced.tendsto_nhds_iff.mp hc)
    ({false} ×ˢ sequence) (isCompact_singleton.prod sequence_compact)
    ({false} ×ˢ hood 0) ((isOpen_discrete {false}).prod (isOpen_hood 0))
    (by rintro ⟨b, x⟩ ⟨rfl, hx⟩; refine ⟨rfl, ?_⟩
        rcases hx with rfl | ⟨i, rfl⟩; exacts [trivial, Or.inl ⟨rfl, Nat.zero_le _⟩])
  obtain ⟨n, hn⟩ := (eventually_curry_iff.mp ev).exists
  obtain ⟨k, hk⟩ := hn.exists
  have bad := hk (x := (false, piece (Nat.pair n k) 0 (RigidSubtree.root (Nat.pair n k))))
    ⟨rfl, Or.inr ⟨Nat.pair n k, rfl⟩⟩
  have bad2 := bad.2
  change flipFun (Nat.pair n k) 1 2 (flipFun (Nat.pair n k) 0 1
    (piece (Nat.pair n k) 0 (RigidSubtree.root (Nat.pair n k)))) ∈ hood 0 at bad2
  simp only [flipFun, ↓reduceIte, Equiv.swap_apply_left, hood, mem_ofPred_eq] at bad2
  rcases bad2 with ⟨h0, _⟩ | ⟨h1, _⟩
  · revert h0; decide
  · revert h1; decide

end TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace
