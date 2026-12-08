/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0906.Universal
public import Mathlib.Data.List.Lex
public import Mathlib.Basic.Denumerable

/-!
# The almost disjoint family of Hrušák and Martínez-Ruiz

We work on the binary tree `List Bool`, coded into `ℕ`. Two comparable nodes are compared
through the universal tournament `tau` on their lengths, two incomparable nodes
lexicographically (this is the tournament of Lemma 2.5 of Hrušák and Martínez-Ruiz,
*Selections and weak orderability*, Fund. Math. 203, 2009). Each strict linear order `r` on `ℕ`
is coded by a branch of the tree; pulling `r` back to the nodes of that branch and applying
`exists_pair` gives two sets of nodes on it. The family `family` of all these sets is almost
disjoint, the tournament is almost aligned on it, and it defeats every linear order
(`family_spec`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0906

open TopologyByExample.OpenProblems.Solutions.TbeOp0906.PsiSpace

/-! ### Lexicographic comparison of incomparable lists -/

theorem append_lt_append_iff : ∀ (u v w w' : List Bool), ¬ u <+: v → ¬ v <+: u →
    (u ++ w < v ++ w' ↔ u < v)
  | [], _, _, _, h, _ => absurd (List.nil_prefix) h
  | _ :: _, [], _, _, _, h => absurd (List.nil_prefix) h
  | a :: u, b :: v, w, w', h₁, h₂ => by
    by_cases hab : a = b
    · subst hab
      simp only [List.cons_prefix_cons, true_and] at h₁ h₂
      simp only [List.cons_append, List.cons_lt_cons_iff, true_and, lt_self_iff_false,
        false_or]
      exact append_lt_append_iff u v w w' h₁ h₂
    · simp only [List.cons_append, List.cons_lt_cons_iff, hab, false_and, or_false]

/-! ### Branches -/

/-- The node of length `k` on the branch `f`. -/
def pre (f : ℕ → Bool) (k : ℕ) : List Bool := (List.range k).map f

@[simp] theorem length_pre (f : ℕ → Bool) (k : ℕ) : (pre f k).length = k := by
  simp [pre]

theorem getElem_pre (f : ℕ → Bool) {k i : ℕ} (hi : i < (pre f k).length) :
    (pre f k)[i] = f i := by
  simp [pre]

theorem pre_prefix (f : ℕ → Bool) {k l : ℕ} (h : k ≤ l) : pre f k <+: pre f l := by
  rw [List.prefix_iff_eq_take, length_pre, pre, pre, ← List.map_take, List.take_range,
    min_eq_left h]

theorem pre_comparable (f : ℕ → Bool) (k l : ℕ) : pre f k <+: pre f l ∨ pre f l <+: pre f k := by
  rcases le_total k l with h | h
  · exact Or.inl (pre_prefix f h)
  · exact Or.inr (pre_prefix f h)

/-- Nodes on two branches past a point where the branches differ are incomparable. -/
theorem not_pre_prefix {f g : ℕ → Bool} {m k l : ℕ} (hm : f m ≠ g m) (hk : m < k) :
    ¬ pre f k <+: pre g l := by
  intro h
  have h' := h.getElem (i := m) (by simpa using hk)
  rw [getElem_pre, getElem_pre] at h'
  exact hm h'

theorem pre_lt_pre_iff {f g : ℕ → Bool} {m k l : ℕ} (hm : f m ≠ g m) (hk : m < k)
    (hl : m < l) : pre f k < pre g l ↔ pre f (m + 1) < pre g (m + 1) := by
  obtain ⟨w, hw⟩ := pre_prefix f (Nat.succ_le_of_lt hk)
  obtain ⟨w', hw'⟩ := pre_prefix g (Nat.succ_le_of_lt hl)
  rw [← hw, ← hw']
  exact append_lt_append_iff _ _ _ _ (not_pre_prefix hm (Nat.lt_succ_self m))
    (not_pre_prefix (Ne.symm hm) (Nat.lt_succ_self m))

theorem pre_injective (f : ℕ → Bool) : Function.Injective (pre f) := by
  intro k l h
  simpa using congrArg List.length h

/-! ### The tournament on the tree -/

/-- The tournament on nodes: `tau` on lengths for comparable nodes, lexicographic for
incomparable ones. -/
def tree (u v : List Bool) : Prop :=
  ((u <+: v ∨ v <+: u) ∧ tau u.length v.length) ∨ (¬ (u <+: v ∨ v <+: u) ∧ u < v)

theorem tree_of_comparable {u v : List Bool} (h : u <+: v ∨ v <+: u) :
    tree u v ↔ tau u.length v.length := by
  simp [tree, h]

theorem tree_of_incomparable {u v : List Bool} (h : ¬ (u <+: v ∨ v <+: u)) :
    tree u v ↔ u < v := by
  simp only [tree, h, false_and, not_false_eq_true, true_and, false_or]

theorem isTournament_tree : IsTournament tree := by
  intro u v huv
  by_cases h : u <+: v ∨ v <+: u
  · have h' : v <+: u ∨ u <+: v := h.symm
    rw [tree_of_comparable h, tree_of_comparable h']
    apply isTournament_tau
    intro hl
    rcases h with h | h
    · exact huv (h.eq_of_length hl)
    · exact huv (h.eq_of_length hl.symm).symm
  · have h' : ¬ (v <+: u ∨ u <+: v) := fun h'' => h h''.symm
    rw [tree_of_incomparable h, tree_of_incomparable h']
    constructor
    · exact fun h₁ h₂ => lt_asymm h₁ h₂
    · intro h₁
      rcases lt_trichotomy u v with h₂ | h₂ | h₂
      · exact h₂
      · exact absurd h₂ huv
      · exact absurd h₂ h₁

/-- A coding of the nodes by natural numbers. -/
noncomputable def code : List Bool ≃ ℕ :=
  @Denumerable.eqv _ (Denumerable.ofEncodableOfInfinite (List Bool))

/-- The tournament on `ℕ` used for the counterexample. -/
def tt (a b : ℕ) : Prop := tree (code.symm a) (code.symm b)

theorem isTournament_tt : IsTournament tt := fun _ _ hab =>
  isTournament_tree _ _ (fun h => hab (code.symm.injective h))

theorem tt_code (u v : List Bool) : tt (code u) (code v) ↔ tree u v := by
  simp [tt]

/-- The coded nodes of the branch `f`. -/
noncomputable def node (f : ℕ → Bool) (k : ℕ) : ℕ := code (pre f k)

theorem node_injective (f : ℕ → Bool) : Function.Injective (node f) :=
  code.injective.comp (pre_injective f)

/-- Almost disjointness of distinct branches. -/
theorem inter_node_finite {f g : ℕ → Bool} (hfg : f ≠ g) (K K' : Set ℕ) :
    (node f '' K ∩ node g '' K').Finite := by
  obtain ⟨m, hm⟩ := Function.ne_iff.mp hfg
  apply ((finite_Iic m).image (node f)).subset
  rintro _ ⟨⟨k, -, rfl⟩, ⟨l, -, hl⟩⟩
  refine ⟨k, ?_, rfl⟩
  have hpre : pre g l = pre f k := code.injective hl
  have hkl : l = k := by simpa using congrArg List.length hpre
  subst hkl
  by_contra hmk
  exact not_pre_prefix (l := l) hm (not_le.mp hmk) (hpre ▸ List.prefix_refl (pre g l))

/-- Distinct branches are almost aligned. -/
theorem dom_node {f g : ℕ → Bool} {m : ℕ} (hm : f m ≠ g m)
    (hlt : pre f (m + 1) < pre g (m + 1)) (K K' : Set ℕ) :
    Dom tt (node f '' K) (node g '' K') := by
  refine ⟨node f '' Iic m ∪ node g '' Iic m, ((finite_Iic m).image _).union
    ((finite_Iic m).image _), ?_⟩
  rintro _ ⟨k, -, rfl⟩ _ ⟨l, -, rfl⟩ hk hl
  have hk' : m < k := by
    by_contra h
    exact hk (Or.inl ⟨k, not_lt.mp h, rfl⟩)
  have hl' : m < l := by
    by_contra h
    exact hl (Or.inr ⟨l, not_lt.mp h, rfl⟩)
  rw [node, node, tt_code, tree_of_incomparable (fun h => h.elim
    (not_pre_prefix hm hk') (not_pre_prefix (Ne.symm hm) hl'))]
  exact (pre_lt_pre_iff hm hk' hl').mpr hlt

theorem dom_node_or {f g : ℕ → Bool} (hfg : f ≠ g) (K K' : Set ℕ) :
    Dom tt (node f '' K) (node g '' K') ∨ Dom tt (node g '' K') (node f '' K) := by
  obtain ⟨m, hm⟩ := Function.ne_iff.mp hfg
  rcases lt_trichotomy (pre f (m + 1)) (pre g (m + 1)) with h | h | h
  · exact Or.inl (dom_node hm h K K')
  · exfalso
    exact not_pre_prefix (l := m + 1) hm (Nat.lt_succ_self m) (h ▸ List.prefix_refl _)
  · exact Or.inr (dom_node (Ne.symm hm) h K' K)

/-- A set of nodes on one branch, almost aligned for `tau` in positions, is almost aligned
with every node. -/
theorem aligned_node (f : ℕ → Bool) {K : Set ℕ} (hK : Aligned tau K) (a : ℕ) :
    {x ∈ node f '' K | ¬ tt a x}.Finite ∨ {x ∈ node f '' K | ¬ tt x a}.Finite := by
  set u := code.symm a with hu
  have ha : a = code u := by simp [hu]
  -- reduce to positions
  have himg : ∀ p : ℕ → Prop, {k ∈ K | p k}.Finite →
      {x ∈ node f '' K | ∃ k ∈ K, x = node f k ∧ p k}.Finite := by
    intro p hp
    apply (hp.image (node f)).subset
    rintro _ ⟨-, k, hk, rfl, hpk⟩
    exact ⟨k, ⟨hk, hpk⟩, rfl⟩
  have hsub : ∀ p : ℕ → ℕ → Prop, {x ∈ node f '' K | p a x} ⊆
      {x ∈ node f '' K | ∃ k ∈ K, x = node f k ∧ p a (node f k)} := by
    rintro p _ ⟨⟨k, hk, rfl⟩, hp⟩
    exact ⟨⟨k, hk, rfl⟩, k, hk, rfl, hp⟩
  have hsub' : ∀ p : ℕ → ℕ → Prop, {x ∈ node f '' K | p x a} ⊆
      {x ∈ node f '' K | ∃ k ∈ K, x = node f k ∧ p (node f k) a} := by
    rintro p _ ⟨⟨k, hk, rfl⟩, hp⟩
    exact ⟨⟨k, hk, rfl⟩, k, hk, rfl, hp⟩
  suffices h : {k ∈ K | ¬ tree u (pre f k)}.Finite ∨ {k ∈ K | ¬ tree (pre f k) u}.Finite by
    rcases h with h | h
    · refine Or.inl ((himg _ h).subset ((hsub (fun a x => ¬ tt a x)).trans ?_))
      rintro _ ⟨hx, k, hk, rfl, hp⟩
      refine ⟨hx, k, hk, rfl, ?_⟩
      rwa [ha, node, tt_code] at hp
    · refine Or.inr ((himg _ h).subset ((hsub' (fun x a => ¬ tt x a)).trans ?_))
      rintro _ ⟨hx, k, hk, rfl, hp⟩
      refine ⟨hx, k, hk, rfl, ?_⟩
      rwa [ha, node, tt_code] at hp
  set j := u.length
  by_cases hon : u = pre f j
  · -- the node lies on the branch: use the alignment of positions
    have hcomp : ∀ k, (tree u (pre f k) ↔ tau j k) ∧ (tree (pre f k) u ↔ tau k j) := by
      intro k
      rw [hon]
      exact ⟨by rw [tree_of_comparable (pre_comparable f j k), length_pre, length_pre],
        by rw [tree_of_comparable (pre_comparable f k j), length_pre, length_pre]⟩
    rcases hK j with h | h
    · exact Or.inl (h.subset fun k hk => ⟨hk.1, fun h' => hk.2 ((hcomp k).1.mpr h')⟩)
    · exact Or.inr (h.subset fun k hk => ⟨hk.1, fun h' => hk.2 ((hcomp k).2.mpr h')⟩)
  · -- off the branch: the comparison is eventually constant
    have hinc : ¬ u <+: pre f j := fun h => hon (h.eq_of_length (by simp [j]))
    have hinc' : ¬ pre f j <+: u := fun h => hon (h.eq_of_length (by simp [j])).symm
    have hfar : ∀ k, j < k → ¬ (u <+: pre f k ∨ pre f k <+: u) := by
      intro k hk h
      rcases h with h | h
      · exact hinc (List.prefix_of_prefix_length_le h (pre_prefix f hk.le) (by simp [j]))
      · have := h.length_le
        simp only [length_pre] at this
        omega
    have hdecomp : ∀ k, j < k → ∃ w, pre f k = pre f j ++ w := fun k hk =>
      let ⟨w, hw⟩ := pre_prefix f hk.le
      ⟨w, hw.symm⟩
    rcases lt_trichotomy u (pre f j) with hlt | heq | hgt
    · refine Or.inl ((finite_Iic j).subset ?_)
      intro k hk
      by_contra hkj
      have hkj' : j < k := not_le.mp hkj
      apply hk.2
      rw [tree_of_incomparable (hfar k hkj')]
      obtain ⟨w, hw⟩ := hdecomp k hkj'
      rw [hw]
      simpa using (append_lt_append_iff u (pre f j) [] w hinc hinc').mpr hlt
    · exact absurd heq hon
    · refine Or.inr ((finite_Iic j).subset ?_)
      intro k hk
      by_contra hkj
      have hkj' : j < k := not_le.mp hkj
      apply hk.2
      have hfar' : ¬ (pre f k <+: u ∨ u <+: pre f k) := fun h => hfar k hkj' h.symm
      rw [tree_of_incomparable hfar']
      obtain ⟨w, hw⟩ := hdecomp k hkj'
      rw [hw]
      simpa using (append_lt_append_iff (pre f j) u w [] hinc' hinc).mpr hgt

/-! ### Coding linear orders by branches -/

/-- The branch coding a relation on `ℕ`. -/
noncomputable def branch (r : ℕ → ℕ → Prop) : ℕ → Bool := fun k =>
  @decide (r k.unpair.1 k.unpair.2) (Classical.propDecidable _)

theorem branch_injective : Function.Injective branch := by
  intro r s h
  funext a b
  have := congrFun h (Nat.pair a b)
  simp only [branch, Nat.unpair_pair] at this
  exact propext (by simpa using this)

/-- The strict linear orders on `ℕ`. -/
abbrev Orders := {r : ℕ → ℕ → Prop // IsStrictLinear r}

/-- The order `r` pulled back to positions on its own branch. -/
def posOrder (r : Orders) (k l : ℕ) : Prop := r.val (node (branch r.val) k) (node (branch r.val) l)

theorem isStrictLinear_posOrder (r : Orders) : IsStrictLinear (posOrder r) :=
  ⟨fun _ => r.property.irrefl _, fun _ _ _ => r.property.trans _ _ _,
    fun _ _ hab => r.property.total _ _ fun h => hab (node_injective _ h)⟩

theorem exists_pair_posOrder (r : Orders) :
    ∃ K : Bool → Set ℕ, (K false).Infinite ∧ (K true).Infinite ∧ Disjoint (K false) (K true) ∧
      (∀ a ∈ K false, ∀ b ∈ K true, tau a b) ∧ Aligned tau (K false) ∧ Aligned tau (K true) ∧
      (FinPred (posOrder r) (K false ∪ K true) ∨
        FinPred (fun a b => posOrder r b a) (K false ∪ K true)) := by
  obtain ⟨K₀, K₁, h⟩ := exists_pair isTournament_tau univ_tau (isStrictLinear_posOrder r)
  exact ⟨fun b => if b then K₁ else K₀, h⟩

/-- The two position sets chosen for the order `r`. -/
noncomputable def posSets (r : Orders) : Bool → Set ℕ := (exists_pair_posOrder r).choose

theorem posSets_spec (r : Orders) :
    (posSets r false).Infinite ∧ (posSets r true).Infinite ∧
      Disjoint (posSets r false) (posSets r true) ∧
      (∀ a ∈ posSets r false, ∀ b ∈ posSets r true, tau a b) ∧
      Aligned tau (posSets r false) ∧ Aligned tau (posSets r true) ∧
      (FinPred (posOrder r) (posSets r false ∪ posSets r true) ∨
        FinPred (fun a b => posOrder r b a) (posSets r false ∪ posSets r true)) :=
  (exists_pair_posOrder r).choose_spec

/-- The member of the family attached to the order `r` and the index `b`. -/
noncomputable def member (r : Orders) (b : Bool) : Set ℕ := node (branch r.val) '' posSets r b

/-- The almost disjoint family. -/
noncomputable def family : Set (Set ℕ) := range fun q : Orders × Bool => member q.1 q.2

theorem posSets_infinite (r : Orders) (b : Bool) : (posSets r b).Infinite := by
  cases b
  · exact (posSets_spec r).1
  · exact (posSets_spec r).2.1

theorem posSets_aligned (r : Orders) (b : Bool) : Aligned tau (posSets r b) := by
  cases b
  · exact (posSets_spec r).2.2.2.2.1
  · exact (posSets_spec r).2.2.2.2.2.1

theorem posSets_disjoint (r : Orders) {b b' : Bool} (h : b ≠ b') :
    Disjoint (posSets r b) (posSets r b') := by
  cases b <;> cases b'
  · exact absurd rfl h
  · exact (posSets_spec r).2.2.1
  · exact (posSets_spec r).2.2.1.symm
  · exact absurd rfl h

theorem member_infinite (r : Orders) (b : Bool) : (member r b).Infinite :=
  (posSets_infinite r b).image (node_injective _).injOn

theorem member_disjoint (r : Orders) {b b' : Bool} (h : b ≠ b') :
    Disjoint (member r b) (member r b') :=
  (disjoint_image_iff (node_injective _)).mpr (posSets_disjoint r h)

theorem dom_member_same (r : Orders) : Dom tt (member r false) (member r true) := by
  refine ⟨∅, finite_empty, ?_⟩
  rintro _ ⟨k, hk, rfl⟩ _ ⟨l, hl, rfl⟩ - -
  have hkl : k ≠ l := fun h => Set.disjoint_left.mp (posSets_spec r).2.2.1 hk (h ▸ hl)
  rw [node, node, tt_code, tree_of_comparable (pre_comparable _ k l), length_pre, length_pre]
  exact (posSets_spec r).2.2.2.1 k hk l hl

theorem family_infinite : ∀ S ∈ family, S.Infinite := by
  rintro _ ⟨⟨r, b⟩, rfl⟩
  exact member_infinite r b

theorem family_pairwise : family.Pairwise fun S S' => (S ∩ S').Finite := by
  rintro _ ⟨⟨r, b⟩, rfl⟩ _ ⟨⟨s, b'⟩, rfl⟩ hne
  by_cases hrs : r = s
  · subst hrs
    have hb : b ≠ b' := fun h => hne (by subst h; rfl)
    rw [(member_disjoint r hb).inter_eq]
    exact finite_empty
  · exact inter_node_finite (fun h => hrs (Subtype.ext (branch_injective h))) _ _

theorem family_dom : ∀ S ∈ family, ∀ S' ∈ family, S ≠ S' → Dom tt S S' ∨ Dom tt S' S := by
  rintro _ ⟨⟨r, b⟩, rfl⟩ _ ⟨⟨s, b'⟩, rfl⟩ hne
  by_cases hrs : r = s
  · subst hrs
    have hb : b ≠ b' := fun h => hne (by subst h; rfl)
    cases b <;> cases b'
    · exact absurd rfl hb
    · exact Or.inl (dom_member_same r)
    · exact Or.inr (dom_member_same r)
    · exact absurd rfl hb
  · exact dom_node_or (fun h => hrs (Subtype.ext (branch_injective h))) _ _

theorem family_aligned : ∀ m, ∀ S ∈ family, {x ∈ S | ¬ tt m x}.Finite ∨
    {x ∈ S | ¬ tt x m}.Finite := by
  rintro m _ ⟨⟨r, b⟩, rfl⟩
  exact aligned_node _ (posSets_aligned r b) m

theorem finPred_image {r : ℕ → ℕ → Prop} (g : ℕ → ℕ) {W : Set ℕ}
    (h : FinPred (fun k l => r (g k) (g l)) W) : FinPred r (g '' W) := by
  rintro _ ⟨l, hl, rfl⟩
  apply ((h l hl).image g).subset
  rintro _ ⟨⟨k, hk, rfl⟩, hr⟩
  exact ⟨k, ⟨hk, hr⟩, rfl⟩

theorem family_defeats : ∀ r : ℕ → ℕ → Prop, IsStrictLinear r → ∃ S₀ ∈ family, ∃ S₁ ∈ family,
    S₀ ≠ S₁ ∧ (FinPred r (S₀ ∪ S₁) ∨ FinPred (fun a b => r b a) (S₀ ∪ S₁)) := by
  intro r hr
  let o : Orders := ⟨r, hr⟩
  refine ⟨member o false, ⟨(o, false), rfl⟩, member o true, ⟨(o, true), rfl⟩, ?_, ?_⟩
  · intro h
    obtain ⟨x, hx⟩ := (member_infinite o false).nonempty
    exact Set.disjoint_left.mp (member_disjoint o (by decide)) hx (h ▸ hx)
  · rw [member, member, ← image_union]
    rcases (posSets_spec o).2.2.2.2.2.2 with h | h
    · exact Or.inl (finPred_image _ h)
    · exact Or.inr (finPred_image (r := fun a b => r b a) _ h)

end TopologyByExample.OpenProblems.Solutions.TbeOp0906
