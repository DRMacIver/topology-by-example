/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.Cofinite
public import TopologyByExample.Spaces.TinyBundle002

/-!
# `TopologyByExample.Spaces.KannanHausdorff`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.KannanColors
section _Consolidated_001

/-!
# Open sets separating neighbours in the Kannan–Rajagopalan–Hart space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.Kannan

open Space

/-- A union of entire cones in a single tree. -/
def flare (y : Node) (P : D → Prop) : Set Node :=
  {z | ∃ d, P d ∧ d :: y <:+ z}

theorem flare_cons {y x : Node} {P : D → Prop} {d : D} :
    d :: x ∈ flare y P ↔ (x = y ∧ P d) ∨ x ∈ flare y P := by
  simp only [flare, mem_ofPred_eq, List.suffix_cons_iff, List.cons.injEq]
  constructor
  · rintro ⟨a, ha, (⟨rfl, rfl⟩ | h)⟩
    · exact Or.inl ⟨rfl, ha⟩
    exact Or.inr ⟨a, ha, h⟩
  · rintro (⟨rfl, h⟩ | ⟨a, ha, h⟩)
    · exact ⟨_, h, Or.inl ⟨rfl, rfl⟩⟩
    exact ⟨_, ha, Or.inr h⟩

theorem longer {y z : Node} {P : D → Prop} (h : z ∈ flare y P) : y.length < z.length := by
  obtain ⟨d, _, hd⟩ := h
  exact hd.length_le

/-- Membership in a tree-open set is inherited by many immediate children. -/
def TreeOpen (i : ℤ) (A : Set Node) :=
  ∀ x ∈ A, ∀ᶠ d in (u i x : Filter D), d :: x ∈ A

theorem flare_open (i : ℤ) (y : Node) (P : D → Prop) : TreeOpen i (flare y P) :=
  fun _ hx ↦ Eventually.of_forall fun _ ↦ flare_cons.mpr (.inr hx)

theorem compl_flare_open (i : ℤ) (y : Node) {P : D → Prop}
    (h : ∀ᶠ d in (u i y : Filter D), ¬P d) : TreeOpen i (flare y P)ᶜ := by
  intro x hx
  by_cases he : x = y
  · subst x
    exact h.mono fun _ hn hc ↦ (flare_cons.mp hc).elim (fun e ↦ hn e.2) hx
  exact Eventually.of_forall fun _ hc ↦ (flare_cons.mp hc).elim (fun e ↦ he e.1) hx

/-- Almost every arm of a port is contained in the indicated set. -/
def Accept (A : Set Node) (p : Node × ℕ) : Prop :=
  ∀ᶠ b in cofinite, ∀ y, arm p b y → y ∈ A

private theorem next_accept {A : Set Node} {p : Node × ℕ} {d : D}
    (h : ∀ y, arm p (reindex ℕ Branch d.1) y → y ∈ A) : Accept A (step p d) :=
  Eventually.of_forall fun _ y hy ↦ h y
    (((List.suffix_cons _ _).trans (List.suffix_cons _ _)).trans hy)

/-- Extend an odd-layer open set to the attached even layer. -/
def liftSet (i : ℤ) (s : Bool) (A : Set Node) : Set Node := {x | match x with
  | [] => ∀ᶠ d in (u i [] : Filter D), Accept A (start s d)
  | a :: l => Accept A (port s (a :: l))}

theorem lift_nonroot {i : ℤ} {s : Bool} {A : Set Node} {x : Node} (h : x ≠ []) :
    x ∈ liftSet i s A ↔ Accept A (port s x) := by
  cases x <;> simp_all [liftSet]

theorem lift_open (i : ℤ) (s : Bool) (A : Set Node) : TreeOpen i (liftSet i s A) := by
  intro x hx
  by_cases he : x = []
  · subst x
    exact hx
  have ha := (lift_nonroot he).mp hx
  let T := {b | ∀ y, arm (port s x) b y → y ∈ A}
  have hf : (reindex ℕ Branch ⁻¹' Tᶜ).Finite :=
    (mem_cofinite.mp ha).preimage (reindex _ _).injective.injOn
  obtain ⟨n, hn⟩ := hf.bddAbove
  filter_upwards [late i x n] with d hd
  rw [lift_nonroot (by simp), port_cons he]
  apply next_accept
  exact show reindex ℕ Branch d.1 ∈ T from by_contra fun ht ↦ hd.not_ge (hn ht)

private theorem small_avoid {y : Node} {P : D → Prop} {p : Node × ℕ}
    (hl : p.1.length ≤ y.length)
    (he : p.1 = y → ∀ᶠ b in cofinite, ¬P (p.2, b)) : Accept (flare y P)ᶜ p := by
  have h : ∀ᶠ b in cofinite, p.1 = y → ¬P (p.2, b) := by
    by_cases hh : p.1 = y
    · exact (he hh).mono fun _ h _ ↦ h
    exact Eventually.of_forall fun _ h ↦ (hh h).elim
  have hf : ∀ᶠ b in cofinite, (p.2, b) ∉ y := by
    simpa [eventually_cofinite] using
      (List.finite_toSet y).preimage (f := fun b : Branch ↦ (p.2, b))
        (Function.Injective.injOn (fun _ _ h ↦ congrArg Prod.snd h))
  filter_upwards [h, hf] with b hb hn
  rintro z hz ⟨d, hd, hs⟩
  change (p.2, b) :: p.1 <:+ z at hz
  have ha : (p.2, b) :: p.1 <:+ d :: y := by
    rcases List.suffix_or_suffix_of_suffix hz hs with h' | h'
    · exact h'
    rw [h'.eq_of_length (le_antisymm h'.length_le (Nat.succ_le_succ hl))]
  rcases List.suffix_cons_iff.mp ha with h' | h'
  · obtain ⟨rfl, hpy⟩ := List.cons.inj h'
    exact hb hpy hd
  exact hn (h'.mem List.mem_cons_self)

private theorem root_avoid (i : ℤ) (s : Bool) (y : Node) {P : D → Prop}
    (n : ℕ) (h : ∀ d, P d → d.1 = n) : [] ∈ liftSet i s (flare y P)ᶜ := by
  obtain ⟨m, hm⟩ := ((List.finite_toSet y).image Prod.fst).bddAbove
  apply large
  filter_upwards [eventually_gt_atTop n, eventually_gt_atTop m] with j hn hj
  intro a
  let p := start s (j, 0, a)
  let d : D := (j, tag s, if s then (reindex Aux (Aux × D × ℕ) a).1
    else (reindex Aux (Aux × ℕ) a).1)
  have hs : [d] <:+ p.1 := by
    cases s
    · simp [d, p, start]
    · simp only [d, p, start, ↓reduceIte, Equiv.swap_apply_left]
      exact List.suffix_cons _ _
  apply Eventually.of_forall
  rintro b z hz ⟨e, he, h'⟩
  have hd : [d] <:+ z := (hs.trans (List.suffix_cons _ _)).trans hz
  have he' : [d] <:+ e :: y := by
    rcases List.suffix_or_suffix_of_suffix hd h' with h1 | h1
    · exact h1
    rw [h1.eq_of_length (le_antisymm h1.length_le (Nat.succ_le_succ y.length.zero_le))]
  rcases List.mem_cons.mp (he'.mem List.mem_cons_self) with rfl | hd'
  · exact hn.ne (h _ he).symm
  exact hj.not_ge (hm ⟨d, hd', rfl⟩)

private theorem root_tag (i : ℤ) (s : Bool) {P : D → Prop}
    (h : ∀ d : D, d.2.1 = tag s → P d) : [] ∈ liftSet i s (flare [] P) := by
  apply large
  apply Eventually.of_forall
  intro j a
  apply Eventually.of_forall
  intro b z hz
  cases s
  · simp only [arm, start, Bool.false_eq_true, ↓reduceIte, Equiv.swap_apply_left] at hz
    exact ⟨_, h _ rfl, (List.suffix_cons _ _).trans hz⟩
  · simp only [arm, start, ↓reduceIte, Equiv.swap_apply_left] at hz
    exact ⟨_, h _ rfl, ((List.suffix_cons _ _).trans (List.suffix_cons _ _)).trans hz⟩

/-- Seen from one odd layer, a point is either a node or attached on one side. -/
inductive View
  | node (x : Node)
  | near (s : Bool) (x : Node)

namespace View

/-- Which traces in layer i give neighbourhoods of the specified point? -/
def sees (i : ℤ) (A : Set Node) : View → Prop
  | node x => x ∈ A
  | near s x => x ∈ liftSet (adj i (!s)) s A

/-- Two views distinguishable by a clopen trace. -/
def Sep (i : ℤ) (v w : View) : Prop :=
  ∃ A : Set Node, TreeOpen i A ∧ TreeOpen i Aᶜ ∧ sees i A v ∧ sees i Aᶜ w

theorem Sep.symm {i : ℤ} {v w : View} : Sep i v w → Sep i w v := by
  rintro ⟨A, ha, hb, hv, hw⟩
  exact ⟨Aᶜ, hb, by rwa [compl_compl], hw, by rwa [compl_compl]⟩

private theorem node_test (i : ℤ) (d : D) (x : Node) (v : View)
    (h : sees i (flare x (· = d))ᶜ v) : Sep i (node (d :: x)) v := by
  refine ⟨flare x (· = d), flare_open _ _ _, compl_flare_open _ _ ?_, ⟨d, rfl, by rfl⟩, h⟩
  exact (late _ _ d.1).mono fun _ ht he ↦ ht.ne (congrArg Prod.fst he.symm)

private theorem row_test (i : ℤ) (s : Bool) {x : Node} (hx : x ≠ []) (v : View)
    (h : sees i (flare (port s x).1 (fun d ↦ d.1 = (port s x).2))ᶜ v) :
    Sep i (near s x) v := by
  refine ⟨_, flare_open _ _ _, compl_flare_open _ _ ?_, ?_, h⟩
  · exact (late _ _ _).mono fun _ ht he ↦ ht.ne he.symm
  exact (lift_nonroot hx).mpr (Eventually.of_forall fun b _ hb ↦ ⟨_, rfl, hb⟩)

private theorem nodes (i : ℤ) (x y : Node) (hl : y.length ≤ x.length) (hne : x ≠ y) :
    Sep i (node x) (node y) := by
  cases x with
  | nil => exact (hne (List.length_eq_zero_iff.mp (Nat.eq_zero_of_le_zero hl)).symm).elim
  | cons d x =>
    apply node_test
    rintro ⟨_, rfl, hs⟩
    exact hne (hs.eq_of_length (le_antisymm hs.length_le hl))

private theorem node_near (i : ℤ) (s : Bool) (x y : Node) :
    Sep i (node x) (near s y) := by
  by_cases hy : y = []
  · subst y
    cases x with
    | nil =>
      apply Sep.symm
      have ht : tag s ≠ 0 := by cases s <;> decide
      exact ⟨flare [] (fun d ↦ d.2.1 = tag s), flare_open _ _ _,
        compl_flare_open _ _ (large _ _ (Eventually.of_forall fun _ _ ↦ Ne.symm ht)),
        root_tag _ _ (fun _ h ↦ h), fun h ↦ (Nat.lt_irrefl 0) (longer h)⟩
    | cons d x => exact node_test i d x _ (root_avoid _ _ _ d.1 fun _ he ↦ congrArg Prod.fst he)
  by_cases hl : x.length ≤ (port s y).1.length
  · exact (row_test i s hy (node x) (fun h ↦ hl.not_gt (longer h))).symm
  cases x with
  | nil => simp at hl
  | cons d x =>
    apply node_test
    apply (lift_nonroot hy).mpr
    apply small_avoid (by simp at hl; omega)
    intro _
    exact (eventually_cofinite_ne d.2).mono fun _ h he ↦ h (congrArg Prod.snd he)

private theorem near_near (i : ℤ) (s t : Bool) {x y : Node} (hx : x ≠ [])
    (hl : (port t y).1.length ≤ (port s x).1.length)
    (hne : near s x ≠ near t y) : Sep i (near s x) (near t y) := by
  apply row_test _ _ hx
  by_cases hy : y = []
  · subst y
    exact root_avoid _ _ _ _ fun _ he ↦ he
  apply (lift_nonroot hy).mpr
  apply small_avoid hl
  intro he
  apply Eventually.of_forall
  intro b hb
  have hp := port_parity s hx
  rw [← he, port_parity t hy] at hp
  have hst : s = t := by cases s <;> cases t <;> simp_all
  subst t
  exact hne (congrArg (near s) (port_injective s (Prod.ext he.symm (Eq.symm hb))))

/-- Distinct points visible from an odd layer have disjoint traces there. -/
theorem sep (i : ℤ) {v w : View} (hne : v ≠ w) : Sep i v w := by
  cases v with
  | node x =>
    cases w with
    | node y =>
      rcases le_total y.length x.length with h | h
      · exact nodes i x y h (fun he ↦ hne (he ▸ rfl))
      exact (nodes i y x h (fun he ↦ hne (he ▸ rfl))).symm
    | near t y => exact node_near i t x y
  | near s x =>
    cases w with
    | node y => exact (node_near i s y x).symm
    | near t y =>
      by_cases hx : x = []
      · subst x
        by_cases hy : y = []
        · subst y
          have ht : tag s ≠ 0 := by cases s <;> decide
          have hn : tag s ≠ tag t := by cases s <;> cases t <;> simp_all [tag]
          refine ⟨flare [] (fun d ↦ d.2.1 = tag s), flare_open _ _ _,
            compl_flare_open _ _ (large _ _ (Eventually.of_forall fun _ _ ↦ Ne.symm ht)),
            root_tag _ _ (fun _ h ↦ h), ?_⟩
          apply large
          apply Eventually.of_forall
          intro j a
          apply Eventually.of_forall
          rintro b z hz ⟨d, hd, hs⟩
          have hd' : d.2.1 = tag t := by
            have h := List.suffix_or_suffix_of_suffix hs hz
            cases t <;> simp [start, List.suffix_cons_iff] at h <;> grind
          exact hn (hd.symm.trans hd')
        exact (near_near i t s hy (Nat.zero_le _) (Ne.symm hne)).symm
      by_cases hy : y = []
      · subst y
        exact near_near i s t hx (Nat.zero_le _) hne
      rcases le_total (port t y).1.length (port s x).1.length with hl | hl
      · exact near_near i s t hx hl hne
      exact (near_near i t s hy hl (Ne.symm hne)).symm

end View

end TopologyByExample.Kannan

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.KannanHausdorff
section _Consolidated_002

/-!
# Separation in the Kannan–Rajagopalan–Hart space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.Kannan

open Space

/-- Recover an actual point from a view on an odd layer. -/
def View.point (i : ℤ) : View → Space
  | .node x => pt i x
  | .near s x => pt (adj i (!s)) x

/-- Put a specified trace on layer i and lift it to the two adjacent layers. -/
def shade (i : ℤ) (A : Set Node) : Set Space := {x | match x with
  | pt j y => (j % 2 = 1 ∧ (j = i → y ∈ A)) ∨
      ∃ s, j = adj i (!s) ∧ y ∈ liftSet j s A
  | _ => False}

theorem shade_open {i : ℤ} {A : Set Node} (hi : i % 2 = 1) (ha : TreeOpen i A) :
    IsOpen (shade i A) := by
  apply open_iff.mpr
  constructor
  · intro j x h
    rcases h with ⟨hj, hx⟩ | ⟨s, hj, hx⟩
    · by_cases he : j = i
      · subst j
        exact (ha x (hx rfl)).mono fun _ hd ↦ Or.inl ⟨hi, fun _ ↦ hd⟩
      exact Eventually.of_forall fun _ ↦ Or.inl ⟨hj, fun e ↦ (he e).elim⟩
    exact (lift_open j s A x hx).mono fun _ hd ↦ Or.inr ⟨s, hj, hd⟩
  · intro j hj x hx h s
    rcases h with ⟨h', _⟩ | ⟨t, ht, h'⟩
    · omega
    have ho : adj j s % 2 = 1 := by unfold adj; split <;> omega
    by_cases he : adj j s = i
    · have hst : s = t := by cases s <;> cases t <;> simp [adj] at ht he ⊢ <;> omega
      subst t
      exact ((lift_nonroot hx).mp h').mono fun b hb y hy ↦ Or.inl ⟨ho, fun _ ↦ hb y hy⟩
    exact Eventually.of_forall fun _ _ _ ↦ Or.inl ⟨ho, fun e ↦ (he e).elim⟩
  · exact False.elim
  · exact False.elim

theorem shade_trace {i : ℤ} {A : Set Node} {x : Node} (h : pt i x ∈ shade i A) : x ∈ A := by
  rcases h with ⟨_, h⟩ | ⟨s, he, _⟩
  · exact h rfl
  cases s <;> simp [adj] at he; omega

private theorem shade_mem {i : ℤ} {A : Set Node} {v : View}
    (hi : i % 2 = 1) (h : View.sees i A v) : View.point i v ∈ shade i A := by
  cases v with
  | node x => exact Or.inl ⟨hi, fun _ ↦ h⟩
  | near s x => exact Or.inr ⟨s, rfl, h⟩

/-- A neighbourhood meeting only finitely many layers. -/
theorem narrow (i : ℤ) (x : Node) :
    ∃ U ∈ 𝓝 (pt i x), ∀ j y, pt j y ∈ U → j = i - 1 ∨ j = i ∨ j = i + 1 := by
  by_cases hi : i % 2 = 0
  · exact ⟨_, (band_open hi).mem_nhds (show i - 1 ≤ i ∧ i ≤ i + 1 by omega),
      fun j _ (h : i - 1 ≤ j ∧ j ≤ i + 1) ↦ by omega⟩
  exact ⟨_, (odd_open (i := i) (by omega)).mem_nhds (mem_range_self x),
    fun j _ h ↦ Or.inr (Or.inl (in_layer.mp h).symm)⟩

private theorem possible {i j : ℤ} {x : Node} (hi : i % 2 = 1)
    (h : pt j x ∈ closure (layer i)) : ∃ v, View.point i v = pt j x := by
  by_cases hj : j % 2 = 1
  · obtain ⟨_, hy, ⟨y, rfl⟩⟩ :=
      mem_closure_iff.mp h _ (odd_open hj) (mem_range_self x)
    rw [in_layer.mp hy]
    exact ⟨.node x, rfl⟩
  obtain ⟨U, hu, hb⟩ := narrow j x
  obtain ⟨_, hy, ⟨y, rfl⟩⟩ := mem_closure_iff_nhds.mp h _ hu
  rcases hb i y hy with he | he | he
  · exact ⟨.near true x, by simp [View.point, adj]; omega⟩
  · omega
  · exact ⟨.near false x, by simp [View.point, adj]; omega⟩

private theorem avoid {i j k : ℤ} {x y : Node} (hi : i % 2 = 1)
    (hne : pt j x ≠ pt k y) : (layer i)ᶜ ∈ 𝓝 (pt j x) ⊓ 𝓝 (pt k y) := by
  by_cases hx : pt j x ∈ closure (layer i)
  · by_cases hy : pt k y ∈ closure (layer i)
    · obtain ⟨v, hv⟩ := possible hi hx
      obtain ⟨w, hw⟩ := possible hi hy
      have hn : v ≠ w := fun e ↦ hne (hv.symm.trans (e ▸ hw))
      obtain ⟨A, ha, hb, h1, h2⟩ := View.sep i hn
      rw [← hv, ← hw]
      refine mem_of_superset (inter_mem
        (mem_inf_of_left ((shade_open hi ha).mem_nhds (shade_mem hi h1)))
        (mem_inf_of_right ((shade_open hi hb).mem_nhds (shade_mem hi h2)))) ?_
      rintro _ ⟨a, b⟩ ⟨z, rfl⟩
      exact shade_trace b (shade_trace a)
    exact mem_inf_of_right (not_not.mp (mt mem_closure_iff_frequently.mpr hy))
  exact mem_inf_of_left (not_not.mp (mt mem_closure_iff_frequently.mpr hx))

theorem odd_meets {U : Set Space} (ho : IsOpen U) (hne : U.Nonempty) :
    ∃ i : ℤ, i % 2 = 1 ∧ ∃ x, pt i x ∈ U := by
  have h : ∃ i x, pt i x ∈ U := by
    obtain ⟨a, ha⟩ := hne
    cases a with
    | pt i x => exact ⟨_, _, ha⟩
    | bot =>
      obtain ⟨i, hi⟩ := ((open_iff.mp ho).lower ha).exists
      exact ⟨i, [], hi []⟩
    | top =>
      obtain ⟨i, hi⟩ := ((open_iff.mp ho).upper ha).exists
      exact ⟨i, [], hi []⟩
  obtain ⟨i, x, hx⟩ := h
  by_cases hi : i % 2 = 1
  · exact ⟨i, hi, x, hx⟩
  obtain ⟨d, hd⟩ := ((open_iff.mp ho).tree i x hx).exists
  obtain ⟨b, hb⟩ := ((open_iff.mp ho).bridge i (by omega) (d :: x) (by simp) hd false).exists
  exact ⟨adj i false, by simp [adj]; omega, _, hb _ (List.suffix_refl _)⟩

private theorem pair {i j : ℤ} {x y : Node} (hne : pt i x ≠ pt j y) :
    Disjoint (𝓝 (pt i x)) (𝓝 (pt j y)) := by
  let F := 𝓝 (pt i x) ⊓ 𝓝 (pt j y)
  have h (k : ℤ) : {z | k % 2 = 1 → z ∉ layer k} ∈ F := by
    by_cases hk : k % 2 = 1
    · exact mem_of_superset (avoid hk hne) fun _ h _ ↦ h
    exact univ_mem' fun _ e ↦ (hk e).elim
  obtain ⟨U, hu, hb⟩ := narrow i x
  have hz := inter_mem (mem_inf_of_left (g := 𝓝 (pt j y)) hu)
    (inter_mem (h (i - 1)) (inter_mem (h i) (h (i + 1))))
  obtain ⟨A, ha, B, hb', he⟩ := mem_inf_iff.mp hz
  rw [disjoint_iff]
  by_contra hn
  have hf : F.NeBot := ⟨hn⟩
  have hs : (interior A ∩ interior B).Nonempty :=
    nonempty_of_mem (show _ ∈ F from inter_mem (mem_inf_of_left (interior_mem_nhds.mpr ha))
      (mem_inf_of_right (interior_mem_nhds.mpr hb')))
  obtain ⟨k, hk, z, hz⟩ := odd_meets (isOpen_interior.inter isOpen_interior) hs
  have hz' : pt k z ∈ A ∩ B := ⟨interior_subset hz.1, interior_subset hz.2⟩
  rw [← he] at hz'
  obtain ⟨hu, hl, hm, hr⟩ := hz'
  rcases hb k z hu with rfl | rfl | rfl
  · exact hl hk (mem_range_self z)
  · exact hm hk (mem_range_self z)
  · exact hr hk (mem_range_self z)

private theorem cut_ends (k : ℤ) (hk : k % 2 = 1) {a b : Space}
    (ha : a ∈ block (· ≤ k) True False) (hb : b ∈ block (k + 2 ≤ ·) False True) :
    Disjoint (𝓝 a) (𝓝 b) := by
  refine Filter.disjoint_iff.mpr ⟨_, (lower_open hk).mem_nhds ha, _,
    (upper_open (by omega)).mem_nhds hb, ?_⟩
  rw [disjoint_left]
  intro x h h'
  cases x with
  | bot => exact h'
  | top => exact h
  | pt j y =>
    change j ≤ k at h
    change k + 2 ≤ j at h'
    omega

private theorem below (i : ℤ) (x : Node) : Disjoint (𝓝 bot) (𝓝 (pt i x)) := by
  apply cut_ends (a := bot) (b := pt i x) (2 * min i 0 - 3) (by omega) trivial
  change 2 * min i 0 - 3 + 2 ≤ i
  omega

private theorem above (i : ℤ) (x : Node) : Disjoint (𝓝 (pt i x)) (𝓝 top) := by
  apply cut_ends (a := pt i x) (b := top) (2 * max i 0 + 1) (by omega) _ trivial
  change i ≤ 2 * max i 0 + 1
  omega

instance : T2Space Space := by
  rw [t2Space_iff_disjoint_nhds]
  intro a b h
  have h' : Disjoint (𝓝 bot) (𝓝 top) := cut_ends 1 (by decide) trivial trivial
  cases a <;> cases b
  · exact (h rfl).elim
  · exact h'
  · exact below _ _
  · exact h'.symm
  · exact (h rfl).elim
  · exact (above _ _).symm
  · exact (below _ _).symm
  · exact above _ _
  · exact pair h

end TopologyByExample.Kannan

end
end _Consolidated_002
