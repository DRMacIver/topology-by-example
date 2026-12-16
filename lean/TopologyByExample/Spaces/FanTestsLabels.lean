/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FanTests

/-!
# Separating the tree of test fans after deletion

A map into the parameter space of a single arm can distinguish all interior points
of that arm. On other arms it is constant, and the inherited values satisfy all
convergence tests. Binary labels distinguish the remaining pairs.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
open TopologyByExample.SequentialBridge TopologyByExample.UniformUltrafilterOmegaOne
open TopologyByExample.BiconnectedBridge

namespace TopologyByExample.FanTests.Tree

variable {J : Type} [System J]

omit [System J] in
private theorem detect {x y : (Set J → Bool)} (hx : Defect x) (hxy : x ≠ y) :
    ∃ f : (Set J → Bool) → Bool, Continuous f ∧ f x = true ∧ f y = false ∧
      ∀ z, ¬Defect z → f z = false := by
  obtain ⟨A, ha⟩ := hx
  obtain ⟨B, hb⟩ := Function.ne_iff.mp hxy
  let C := {z : (Set J → Bool) | z A = z Aᶜ} ∩ {z | z B = x B}
  have hc : IsClopen C := by
    have h₁ : IsClopen {z : (Set J → Bool) | z A = z Aᶜ} :=
      (isClopen_discrete {t : Bool × Bool | t.1 = t.2}).preimage
        (f := fun z : (Set J → Bool) ↦ (z A, z Aᶜ))
          ((continuous_apply A).prodMk (continuous_apply Aᶜ))
    exact h₁.inter ((isClopen_discrete ({x B} : Set Bool)).preimage (continuous_apply B))
  exact ⟨C.boolIndicator, (continuous_boolIndicator_iff_isClopen _).mpr hc,
    (C.mem_iff_boolIndicator _).mp ⟨ha, rfl⟩,
    (C.notMem_iff_boolIndicator _).mp fun h ↦ hb h.2.symm,
    fun _ hz ↦ (C.notMem_iff_boolIndicator _).mp fun h ↦ hz ⟨A, h.1⟩⟩


private theorem arm_mem (D : Set J) (w : TreeOf J) (t : TestOf J) (n : ℕ) (z : Z) :
    arm w t n z ∈ (apex '' D)ᶜ := by
  rintro ⟨i, -, he⟩
  unfold arm at he
  split at he <;> cases he

private theorem closed_apex (D : Set J) : IsClosed (apex '' D) := by
  apply isOpen_compl_iff.mp
  refine isOpen_iff.mpr ⟨fun w t n ↦ ?_, fun w t _ ↦
    Eventually.of_forall fun n ↦ arm_mem D w t n p⟩
  rw [eq_univ_of_forall (fun z ↦ show z ∈ arm w t n ⁻¹' (apex '' D)ᶜ from arm_mem D w t n z)]
  exact isOpen_univ

/-- A continuous rule on each cube suffices if all but finitely many feet of each
test inherit the value at the corresponding child. -/
private theorem continuousOn_rules {Y : Type} [TopologicalSpace Y] {D : Set J}
    (f : (TreeOf J) → Y) (g : (TreeOf J) → (Set J → Bool) → Y)
    (hg : ∀ w, Continuous (g w)) (hc : ∀ w, g w origin = f w)
    (hm : ∀ w, ∀ i ∉ D, g w (evalAt i) = f (apex i))
    (hb : ∀ w z, g w z.val = f (child w z))
    (ha : ∀ w t n, Continuous (f ∘ arm w t n))
    (he : ∀ w t, ∀ᶠ n in atTop, f (feet w t n) = f (child w (t.u n))) :
    ContinuousOn f (apex '' D)ᶜ := by
  apply (continuousOn_open_iff (closed_apex _).isOpen_compl).mpr
  intro V hv
  apply isOpen_iff.mpr
  constructor
  · intro w t n
    rw [preimage_inter, eq_univ_of_forall (fun z ↦
      show z ∈ arm w t n ⁻¹' (apex '' D)ᶜ from arm_mem D w t n z), univ_inter]
    exact hv.preimage (ha w t n)
  intro w t hw
  have hlim : g w t.x = f (point w t.x) := by
    generalize hx : t.x = x
    have hu := hx ▸ t.hx
    rcases hu with rfl | ⟨i, rfl⟩ | h
    · rw [point_origin, hc]
    · rw [point_evalAt]
      exact hm _ _ fun hi ↦ hw.1 (by rw [hx, point_evalAt]; exact mem_image_of_mem _ hi)
    · rw [point_bad _ h]
      exact hb w ⟨x, h⟩
  have hmem : g w t.x ∈ V := hlim.symm ▸ hw.2
  filter_upwards [((hg w).seqContinuous t.ht).eventually (hv.mem_nhds hmem), he w t]
    with n hn hn'
  refine ⟨arm_mem D w t n p, ?_⟩
  change f (feet w t n) ∈ V
  rw [hn', ← hb]
  exact hn

/-- Use a binary label inherited at the root of each arm. -/
private def read (a : J → Bool) (g : (TreeOf J) → Bool → (Set J → Bool) → Bool) :
    (TreeOf J) → Bool :=
  fun x ↦ x.rec a (fun w z b ↦ g w b z.val) (fun w t n _ b ↦ g w b (t.u n).val)

private theorem continuousOn_read {D : Set J} {a : J → Bool}
    {g : (TreeOf J) → Bool → (Set J → Bool) → Bool}
    (hg : ∀ w b, Continuous (g w b)) (hc : ∀ w b, g w b origin = b)
    (hm : ∀ w b, ∀ i ∉ D, g w b (evalAt i) = a i) :
    ContinuousOn (read a g) (apex '' D)ᶜ := by
  refine continuousOn_rules _ (fun w ↦ g w (read a g w)) (fun _ ↦ hg _ _) (fun _ ↦ hc _ _)
    (fun _ ↦ hm _ _) (fun _ _ ↦ rfl) ?_ ?_
  · intro w t n
    have he : read a g ∘ arm w t n = fun _ ↦ read a g (child w (t.u n)) := by
      funext z
      simp only [Function.comp_apply, arm]
      split <;> rfl
    rw [he]
    exact continuous_const
  · intro w t
    exact Eventually.of_forall fun n ↦ by rw [feet_eq]; rfl

private def depth : (TreeOf J) → ℕ
  | apex _ => 0
  | child w _ => depth w + 1
  | inner w _ _ _ => depth w + 2

/-- Distinguish a point of a chosen arm from every other vertex of at most
the same depth, by reading only that arm in the parameter space. -/
private theorem label_inner {D : Set J} (hd : D ∈ (system J))
    (v : (TreeOf J)) (s : (TestOf J)) (m : ℕ) (x : {z : Z // z ≠ q}) (y : (TreeOf J))
    (hne : inner v s m x ≠ y) (hle : depth y ≤ depth (inner v s m x)) :
    ∃ f : (TreeOf J) → Z, ContinuousOn f (apex '' D)ᶜ ∧ f (inner v s m x) ≠ f y := by
  classical
  let g (b : Z) (z : (Set J → Bool)) := if z D then b else q
  let f (a : (TreeOf J)) : Z := a.rec (fun _ ↦ q) (fun _ z b ↦ g b z.val)
    (fun w t n z b ↦ if w = v ∧ t = s ∧ n = m then z.val else g b (t.u n).val)
  have small (w : TreeOf J) (hw : depth w ≤ depth v + 1) : f w = q := by
    induction w with
    | apex _ => rfl
    | child w z ih =>
      change g (f w) z.val = q
      rw [depth] at hw
      simp [g, ih (by omega)]
    | inner w t n z ih =>
      rw [depth] at hw
      have hne' : w ≠ v := fun h ↦ by subst w; omega
      change (if w = v ∧ t = s ∧ n = m then z.val else g (f w) (t.u n).val) = q
      simp [hne', g, ih (by omega)]
  have arm_eq (w : TreeOf J) (t : TestOf J) (n : ℕ) (h : ¬(w = v ∧ t = s ∧ n = m)) :
      f ∘ arm w t n = fun _ ↦ f (child w (t.u n)) := by
    funext z
    simp only [Function.comp_apply, arm]
    split
    · rfl
    · exact ite_eq_right h
  have hc : ContinuousOn f (apex '' D)ᶜ := by
    refine continuousOn_rules _ (fun w ↦ g (f w)) ?_ ?_ ?_ (fun _ _ ↦ rfl) ?_ ?_
    · intro w
      exact (continuous_of_discreteTopology (f := fun b : Bool ↦ if b then f w else q)).comp
        (continuous_apply D)
    · intro w
      simp [g, hd]
    · intro w i hi
      change g (f w) (evalAt i) = q
      simp [g, evalAt, hi]
    · intro w t n
      by_cases h : w = v ∧ t = s ∧ n = m
      · obtain ⟨rfl, rfl, rfl⟩ := h
        have he : f ∘ arm w t n = id := by
          funext z
          by_cases hz : z = q
          · subst z
            rw [Function.comp_apply, arm_q]
            exact small (child w (t.u n)) le_rfl
          · change f (arm w t n z) = z
            rw [show arm w t n z = inner w t n ⟨z, hz⟩ from arm_inner w t n ⟨z, hz⟩]
            exact ite_eq_left ⟨rfl, rfl, rfl⟩
        rw [he]
        exact continuous_id
      rw [arm_eq w t n h]
      exact continuous_const
    · intro w t
      filter_upwards [eventually_gt_atTop m] with n hn
      exact congrFun (arm_eq w t n (fun h ↦ hn.ne h.2.2.symm)) p
  refine ⟨f, hc, ?_⟩
  have he : f (inner v s m x) = x.val := ite_eq_left ⟨rfl, rfl, rfl⟩
  rw [he]
  rw [depth] at hle
  cases y with
  | apex _ => exact x.property
  | child w z =>
    rw [depth] at hle
    change x.val ≠ g (f w) z.val
    simpa [g, small w (by omega)] using x.property
  | inner w t n z =>
    rw [depth] at hle
    change x.val ≠ (if w = v ∧ t = s ∧ n = m then z.val else g (f w) (t.u n).val)
    split
    · rename_i h
      obtain ⟨rfl, rfl, rfl⟩ := h
      exact fun e ↦ hne (congrArg (inner _ _ _) (Subtype.ext e))
    · simpa [g, small w (by omega)] using x.property

private theorem label_child {D : Set J} (hd : D ∈ (system J))
    (v : (TreeOf J)) (x : {x : (Set J → Bool) // Defect x}) (y : (TreeOf J))
    (hne : child v x ≠ y) (hle : depth y ≤ depth (child v x)) :
    ∃ f : (TreeOf J) → Bool, ContinuousOn f (apex '' D)ᶜ ∧
      f (child v x) = true ∧ f y = false := by
  classical
  let z := match y with
    | child w t => if w = v then t.val else origin
    | _ => origin
  have hx : x.val ≠ z := by
    have hxc : x.val ≠ origin := fun e ↦ origin_good (e ▸ x.property)
    cases y with
    | apex _ | inner _ _ _ _ => exact hxc
    | child w t =>
      by_cases hw : w = v
      · subst w
        simp only [z, ite_eq_left rfl]
        exact fun e ↦ hne (congrArg (child v) (Subtype.ext e))
      simpa [z, hw] using hxc
  obtain ⟨d, hdcont, hdx, hdz, hd0⟩ := detect x.property hx
  let a := fun _ : J ↦ false
  let g (w : TreeOf J) (b : Bool) (t : (Set J → Bool)) :=
    if b = false then (if w = v then d t else false) else t D
  let f := read a g
  have hcont : ContinuousOn f (apex '' D)ᶜ := by
    apply continuousOn_read
    · intro w b
      cases b
      · by_cases h : w = v
        · simpa [g, h] using hdcont
        simpa [g, h] using
          (continuous_const : Continuous fun _ : (Set J → Bool) ↦ false)
      simpa only [g, Bool.true_eq_false, ite_false] using
        (continuous_apply D : Continuous fun t : (Set J → Bool) ↦ t D)
    · intro w b
      cases b <;> simp [g, hd0 _ origin_good, hd]
    · intro w b i hi
      cases b <;> simp [g, a, hd0 _ (evalAt_good i), evalAt, hi]
  have small (w : TreeOf J) (hw : depth w ≤ depth v) : f w = false := by
    induction w with
    | apex _ => rfl
    | child w t ih =>
      have hlt : depth w < depth v := hw
      have hne' : w ≠ v := fun h ↦ (lt_irrefl _) (h ▸ hlt)
      change g w (f w) t.val = false
      simp [g, hne', ih hlt.le]
    | inner w t n _ ih =>
      rw [depth] at hw
      have hne' : w ≠ v := fun h ↦ by subst w; omega
      change g w (f w) (t.u n).val = false
      simp [g, hne', ih (by omega)]
  refine ⟨f, hcont, ?_, ?_⟩
  · change g v (f v) _ = true
    simp [g, small v le_rfl, hdx]
  · cases y with
    | apex _ => rfl
    | child w t =>
      change g w (f w) _ = false
      rw [small w (Nat.le_of_succ_le_succ hle)]
      by_cases hw : w = v
      · subst w
        simpa [g, z] using hdz
      simp [g, hw]
    | inner w t n _ =>
      change g w (f w) (t.u n).val = false
      rw [depth, depth] at hle
      have hne' : w ≠ v := fun h ↦ by subst w; omega
      simp [g, hne', small w (by omega)]

/-- A coordinate realising the prescribed values on all surviving marks. -/
private def coord (D : Set J) (a : J → Bool) (b : Bool) : Set J :=
  {i | (i ∈ D ∧ b = true) ∨ (i ∉ D ∧ a i = true)}

private theorem centre_coord {D : Set J} (hd : D ∈ (system J)) (a : J → Bool) (b : Bool) :
    origin (coord D a b) = b := by
  cases b
  · apply Bool.eq_false_iff.mpr
    intro h
    rw [origin_true] at h
    obtain ⟨i, hi, h'⟩ := (system J).nonempty_of_mem ((system J).inter_mem hd h)
    simp [coord, hi] at h'
  · exact (origin_true _).mpr (mem_of_superset hd fun _ h ↦ Or.inl ⟨h, rfl⟩)

omit [System J] in
private theorem mark_coord {D : Set J} (a : J → Bool) (b : Bool) {i : J} (hi : i ∉ D) :
    evalAt i (coord D a b) = a i := by
  simp [evalAt, coord, hi]

/-- After deleting any large set of apexes the remaining tree is totally disconnected. -/
theorem isTotallyDisconnected_compl_apex {D : Set J} (hd : D ∈ (system J)) :
    IsTotallyDisconnected (apex '' D)ᶜ := by
  classical
  intro C hs hc
  have labels {Y : Type} [TopologicalSpace Y] [TotallyDisconnectedSpace Y]
      (x y : (TreeOf J)) (hx : x ∈ C) (hy : y ∈ C)
      (f : (TreeOf J) → Y) (hf : ContinuousOn f (apex '' D)ᶜ) : f x = f y :=
    (hc.image _ (hf.mono hs)).subsingleton (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
  intro x hx y hy
  wlog hle : depth y ≤ depth x generalizing x y
  · exact (this hy hx (le_of_not_ge hle)).symm
  by_contra hne
  cases x with
  | inner w t n z =>
    obtain ⟨f, hf, he⟩ := label_inner hd w t n z y hne hle
    exact he (labels _ _ hx hy f hf)
  | child v z =>
    obtain ⟨f, hf, he, he'⟩ := label_child hd v z y hne hle
    exact Bool.false_ne_true (he'.symm.trans ((labels _ _ hy hx f hf).trans he))
  | apex i =>
    cases y with
    | child _ _ | inner _ _ _ _ => simp [depth] at hle
    | apex j =>
      let a (k : J) : Bool := decide (k = i)
      let g (_ : (TreeOf J)) (b : Bool) (t : (Set J → Bool)) := t (coord D a b)
      have hf : ContinuousOn (read a g) (apex '' D)ᶜ :=
        continuousOn_read (fun _ b ↦ continuous_apply (coord D a b))
          (fun _ b ↦ centre_coord hd a b) (fun _ b _ hi ↦ mark_coord _ b hi)
      have he : a i = a j := labels _ _ hx hy _ hf
      have hji : j ≠ i := fun h ↦ hne (congrArg apex h.symm)
      simp [a, hji] at he

/-- Every nontrivial connected set contains almost all apexes. -/
theorem large_apex {C : Set (TreeOf J)} (hc : IsPreconnected C)
    (hn : ¬C.Subsingleton) : {i | apex i ∈ C} ∈ (system J) := by
  by_contra h
  have hD := ((system J).mem_or_compl_mem {i | apex i ∈ C}).resolve_left h
  apply hn
  apply isTotallyDisconnected_compl_apex hD C _ hc
  rintro _ ha ⟨i, hi, rfl⟩
  exact hi ha

/-- Two disjoint connected parts cannot both contain a large set of apexes. -/
theorem biconnected (hp : PreconnectedSpace (TreeOf J)) : BiconnectedSpace (TreeOf J) where
  toPreconnectedSpace := hp
  partition_subsingleton S T hS hT hd _ := by
    by_contra! h
    obtain ⟨i, hi, hi'⟩ := (system J).nonempty_of_mem ((system J).inter_mem
      (large_apex hS h.1.not_subsingleton) (large_apex hT h.2.not_subsingleton))
    exact disjoint_left.mp hd hi hi'

end TopologyByExample.FanTests.Tree
