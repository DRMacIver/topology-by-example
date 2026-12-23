/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.BinarySouslinTree
public import TopologyByExample.OpenProblems.Resolved.CorsonCompacta.Space
public import TopologyByExample.Spaces.TinyBundle006
import TopologyByExample.Theorems.Separation

/-!
# The compact space of unbounded paths of a Souslin tree

A path of a binary Souslin tree is a nonempty downward closed chain of nodes without a last
element. The paths form a closed subspace of the power of a two-point space by the nodes. For
each node `t` the paths through `t` form a nonempty clopen set. These sets are nested or
disjoint, they separate the paths, and each path is in countably many of them.

A neighbourhood of a path `x` contains all paths which pass through some node `t` of `x` and miss
the least upper bound of `x`, if there is one. The chain condition of the tree gives from this
that the space is hereditarily Lindelöf, hence completely normal.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.SuslinLine.BinarySouslinTree

variable (T : BinarySouslinTree)

/-! ### Nodes -/

variable {T} in
/-- Two initial segments of one node are comparable. -/
theorem prefix_of_height_le {s t u : T.Node} (hs : T.Prefix s u) (ht : T.Prefix t u)
    (h : T.height s ≤ T.height t) : T.Prefix s t :=
  ⟨h, fun a ha ↦ (hs.2 a ha).trans (ht.2 a (ha.trans_le h)).symm⟩

/-- The shortest node. -/
noncomputable def root : T.Node :=
  (T.initial (Classical.arbitrary T.Node) ⊥ bot_le).choose

theorem height_root : T.height T.root = ⊥ :=
  (T.initial (Classical.arbitrary T.Node) ⊥ bot_le).choose_spec.1

theorem root_prefix (t : T.Node) : T.Prefix T.root t :=
  ⟨T.height_root ▸ bot_le, fun _ ha ↦ absurd ha (T.height_root ▸ not_lt_bot)⟩

theorem lt_height_left (t : T.Node) : T.height t < T.height (T.left t) := by
  rw [height_left]
  exact Order.lt_succ _

theorem lt_height_right (t : T.Node) : T.height t < T.height (T.right t) := by
  rw [height_right]
  exact Order.lt_succ _

variable {T} in
/-- A proper extension of a node extends one of its two successors. -/
theorem left_or_right {s t : T.Node} (hst : T.Prefix s t) (h : T.height s < T.height t) :
    T.Prefix (T.left s) t ∨ T.Prefix (T.right s) t := by
  have key : ∀ v : T.Node, T.height v = Order.succ (T.height s) → T.Prefix s v →
      v.val (T.height s) = t.val (T.height s) → T.Prefix v t := by
    refine fun v hv hsv he ↦ ⟨hv ▸ Order.succ_le_of_lt h, fun a ha ↦ ?_⟩
    rcases (Order.lt_succ_iff.1 (hv ▸ ha)).lt_or_eq with ha | rfl
    · exact (hsv.2 a ha).symm.trans (hst.2 a ha)
    · exact he
  exact (T.binary t _ h).imp
    (fun h ↦ key _ (T.height_left s) (T.prefix_left s) ((T.left_value s).trans h.symm))
    (fun h ↦ key _ (T.height_right s) (T.prefix_right s) ((T.right_value s).trans h.symm))

variable {T} in
theorem not_left_and_right {s t : T.Node} (hl : T.Prefix (T.left s) t)
    (hr : T.Prefix (T.right s) t) : False := by
  have h := (hl.2 _ (T.lt_height_left s)).trans (hr.2 _ (T.lt_height_right s)).symm
  rw [T.left_value, T.right_value] at h
  norm_num at h

/-- The nodes of `D` which extend no other node of `D`. -/
def minimals (D : Set T.Node) : Set T.Node := {t ∈ D | ∀ s ∈ D, T.Prefix s t → s = t}

theorem minimals_countable (D : Set T.Node) : (T.minimals D).Countable :=
  T.antichains _ fun s hs _ ht hne h ↦ hne (ht.2 s hs.1 h)

variable {T} in
theorem exists_minimal {D : Set T.Node} {t : T.Node} (ht : t ∈ D) :
    ∃ m ∈ T.minimals D, T.Prefix m t := by
  obtain ⟨m, ⟨hm, hmt⟩, hmin⟩ := (InvImage.wf T.height wellFounded_lt).has_min
    {s | s ∈ D ∧ T.Prefix s t} ⟨t, ht, T.prefix_refl t⟩
  exact ⟨m, ⟨hm, fun s hs hsm ↦ T.eq_of_prefix_of_height_le hsm
    (not_lt.1 (hmin s ⟨hs, T.prefix_trans hsm hmt⟩))⟩, hmt⟩

theorem level_countable (a : OmegaOne) : {t : T.Node | T.height t = a}.Countable :=
  T.antichains _ fun _ hs _ ht hne h ↦ hne (T.eq_of_prefix_of_height_le h (hs.trans ht.symm).ge)

/-- Each countable level bounds only countably many nodes. -/
theorem countable_height_le (a : OmegaOne) : {t : T.Node | T.height t ≤ a}.Countable :=
  ((OmegaOne.countable_Iic a).biUnion fun b _ ↦ T.level_countable b).mono fun t ht ↦
    mem_iUnion₂.2 ⟨T.height t, ht, rfl⟩

/-- Countably many nodes have bounded heights. -/
theorem exists_height_bound {A : Set T.Node} (hA : A.Countable) :
    ∃ d, ∀ t ∈ A, T.height t ≤ d := by
  obtain ⟨d, hd⟩ := OmegaOne.bddAbove_of_countable (hA.image T.height)
  exact ⟨d, fun t ht ↦ hd (mem_image_of_mem _ ht)⟩

/-! ### Paths -/

/-- A nonempty downward closed chain of nodes without a last element, given by its
indicator function. -/
structure IsPath (x : T.Node → Bool) : Prop where
  root : x T.root = true
  chain : ∀ s t, x s = true → x t = true → T.Prefix s t ∨ T.Prefix t s
  down : ∀ s t, T.Prefix s t → x t = true → x s = true
  next : ∀ t, x t = true → x (T.left t) = true ∨ x (T.right t) = true

/-- The space of unbounded paths. -/
abbrev Path : Type := {x : T.Node → Bool // T.IsPath x}

theorem isClosed_isPath : IsClosed {x | T.IsPath x} := by
  have ho : ∀ t : T.Node, IsClosed {x : T.Node → Bool | x t = true} := fun t ↦
    isClosed_eq (continuous_apply t) continuous_const
  have hf : ∀ t : T.Node, IsClosed {x : T.Node → Bool | ¬ x t = true} := fun t ↦
    ((isOpen_discrete ({true} : Set Bool)).preimage
      (continuous_apply (A := fun _ : T.Node ↦ Bool) t)).isClosed_compl
  have he : {x | T.IsPath x} = {x | x T.root = true} ∩
      (⋂ (s) (t), {x | ¬ x s = true} ∪ ({x | ¬ x t = true} ∪ {_x | T.Prefix s t ∨ T.Prefix t s})) ∩
      (⋂ (s) (t), {_x | ¬ T.Prefix s t} ∪ ({x | ¬ x t = true} ∪ {x | x s = true})) ∩
      ⋂ t, {x | ¬ x t = true} ∪ ({x | x (T.left t) = true} ∪ {x | x (T.right t) = true}) := by
    ext x
    simp only [mem_inter_iff, mem_iInter, mem_union, mem_ofPred_eq, ← imp_iff_not_or]
    exact ⟨fun h ↦ ⟨⟨⟨h.root, h.chain⟩, h.down⟩, h.next⟩,
      fun h ↦ ⟨h.1.1.1, h.1.1.2, h.1.2, h.2⟩⟩
  rw [he]
  refine (((ho _).inter ?_).inter ?_).inter ?_
  · exact isClosed_iInter fun s ↦ isClosed_iInter fun t ↦
      (hf s).union ((hf t).union isClosed_const)
  · exact isClosed_iInter fun s ↦ isClosed_iInter fun t ↦
      isClosed_const.union ((hf t).union (ho s))
  · exact isClosed_iInter fun t ↦ (hf t).union ((ho _).union (ho _))

instance : CompactSpace T.Path := isCompact_iff_compactSpace.1 T.isClosed_isPath.isCompact

/-- The paths through a node. -/
def pathCone (t : T.Node) : Set T.Path := {x | x.val t = true}

variable {T}

theorem isClopen_pathCone (t : T.Node) : IsClopen (T.pathCone t) :=
  (isClopen_discrete ({true} : Set Bool)).preimage
    ((continuous_apply t).comp continuous_subtypeVal)

theorem pathCone_root : T.pathCone T.root = univ := eq_univ_of_forall fun x ↦ x.property.root

theorem pathCone_anti {s t : T.Node} (h : T.Prefix s t) : T.pathCone t ⊆ T.pathCone s :=
  fun x hx ↦ x.property.down s t h hx

theorem Path.total {x : T.Path} {s t : T.Node} (hs : x ∈ T.pathCone s) (ht : x ∈ T.pathCone t) :
    T.Prefix s t ∨ T.Prefix t s := x.property.chain s t hs ht

theorem Path.ext_pathCone {x y : T.Path} (h : ∀ t, x ∈ T.pathCone t ↔ y ∈ T.pathCone t) : x = y :=
  Subtype.ext (funext fun t ↦ Bool.eq_iff_iff.2 (h t))

/-- Some path passes through each node: take only negative successors. -/
theorem pathCone_nonempty (t : T.Node) : (T.pathCone t).Nonempty := by
  classical
  let u : ℕ → T.Node := fun n ↦ T.left^[n] t
  have hu : ∀ n, u (n + 1) = T.left (u n) := fun n ↦ Function.iterate_succ_apply' _ _ _
  have hmono : ∀ n m, n ≤ m → T.Prefix (u n) (u m) := by
    intro n m h
    induction h with
    | refl => exact T.prefix_refl _
    | step _ ih => exact T.prefix_trans ih (hu _ ▸ T.prefix_left _)
  refine ⟨⟨fun s ↦ decide (∃ n, T.Prefix s (u n)), ?_⟩, decide_eq_true ⟨0, T.prefix_refl t⟩⟩
  constructor
  · exact decide_eq_true ⟨0, T.root_prefix _⟩
  · intro r s hr hs
    obtain ⟨n, hn⟩ := of_decide_eq_true hr
    obtain ⟨m, hm⟩ := of_decide_eq_true hs
    exact T.prefix_comparable (T.prefix_trans hn (hmono _ _ (le_max_left n m)))
      (T.prefix_trans hm (hmono _ _ (le_max_right n m)))
  · intro r s hrs hs
    obtain ⟨n, hn⟩ := of_decide_eq_true hs
    exact decide_eq_true ⟨n, T.prefix_trans hrs hn⟩
  · intro s hs
    obtain ⟨n, hn⟩ := of_decide_eq_true hs
    have h := hu n ▸ T.prefix_left (u n)
    exact (left_or_right (T.prefix_trans hn h)
      (hn.1.trans_lt (hu n ▸ T.lt_height_left (u n)))).imp
      (fun h ↦ decide_eq_true ⟨n + 1, h⟩) fun h ↦ decide_eq_true ⟨n + 1, h⟩

/-- A path has an element above any two of its elements. -/
theorem Path.exists_above {x : T.Path} {s t : T.Node} (hs : x ∈ T.pathCone s)
    (ht : x ∈ T.pathCone t) : ∃ r, x ∈ T.pathCone r ∧ T.Prefix s r ∧ T.Prefix t r :=
  (Path.total hs ht).elim (fun h ↦ ⟨t, ht, h, T.prefix_refl t⟩)
    fun h ↦ ⟨s, hs, T.prefix_refl s, h⟩

/-- At each of its nodes a path leaves out one successor and passes through the other. -/
theorem Path.exists_sibling {x : T.Path} {t : T.Node} (ht : x ∈ T.pathCone t) :
    ∃ v w, T.Prefix t v ∧ T.height v = Order.succ (T.height t) ∧ x ∈ T.pathCone w ∧
      T.height w = Order.succ (T.height t) ∧ ∀ u, T.Prefix v u → T.Prefix w u → False := by
  rcases x.property.next t ht with h | h
  · exact ⟨T.right t, T.left t, T.prefix_right t, T.height_right t, h, T.height_left t,
      fun _ hv hw ↦ not_left_and_right hw hv⟩
  · exact ⟨T.left t, T.right t, T.prefix_left t, T.height_left t, h, T.height_right t,
      fun _ hv hw ↦ not_left_and_right hv hw⟩

/-- Each path is countable: the nodes branching off from it form an antichain. -/
theorem countable_path (x : T.Path) : {t | x ∈ T.pathCone t}.Countable := by
  choose! v hv using fun t (ht : x ∈ T.pathCone t) ↦ Path.exists_sibling ht
  have key : ∀ s, x ∈ T.pathCone s → ∀ t, x ∈ T.pathCone t → T.Prefix (v s) (v t) → s = t := by
    intro s hs t ht h
    obtain ⟨w, -, hvs, hw, hws, hd⟩ := hv s hs
    obtain ⟨-, htv, hvt, -⟩ := hv t ht
    have hle : T.height s ≤ T.height t := by
      have := h.1
      rwa [hvs, hvt, Order.succ_le_succ_iff] at this
    rcases hle.eq_or_lt with he | hlt
    · rcases Path.total hs ht with h | h
      · exact T.eq_of_prefix_of_height_le h he.ge
      · exact (T.eq_of_prefix_of_height_le h he.le).symm
    · have hwt : T.Prefix w t := by
        rcases Path.total hw ht with h | h
        · exact h
        · exact T.eq_of_prefix_of_height_le h (hws ▸ Order.succ_le_of_lt hlt) ▸ T.prefix_refl _
      exact (hd (v t) h (T.prefix_trans hwt htv)).elim
  have hinj : InjOn v {t | x ∈ T.pathCone t} := fun s hs t ht he ↦
    key s hs t ht (he ▸ T.prefix_refl _)
  refine countable_of_injective_of_countable_image hinj (T.antichains _ ?_)
  rintro _ ⟨s, hs, rfl⟩ _ ⟨t, ht, rfl⟩ hne h
  exact hne (congrArg v (key s hs t ht h))

/-! ### Least upper bounds and neighbourhoods -/

/-- The node `u` is the least upper bound of the path `x`. -/
def IsTop (x : T.Path) (u : T.Node) : Prop :=
  (∀ t, x ∈ T.pathCone t → T.Prefix t u) ∧
    ∀ w, (∀ t, x ∈ T.pathCone t → T.Prefix t w) → T.Prefix u w

/-- A path with least upper bound `u` consists of the proper initial segments of `u`. -/
theorem IsTop.mem_iff {x : T.Path} {u : T.Node} (h : IsTop x u) (t : T.Node) :
    x ∈ T.pathCone t ↔ T.Prefix t u ∧ T.height t < T.height u := by
  refine ⟨fun ht ↦ ⟨h.1 t ht, ?_⟩, fun ⟨htu, hlt⟩ ↦ ?_⟩
  · obtain ⟨-, w, -, -, hw, hwt, -⟩ := Path.exists_sibling ht
    exact (hwt ▸ Order.lt_succ _).trans_le (h.1 w hw).1
  · by_contra ht
    refine hlt.not_ge (h.2 t fun s hs ↦ ?_).1
    exact (T.prefix_comparable (h.1 s hs) htu).resolve_right fun hts ↦ ht (pathCone_anti hts hs)

theorem IsTop.unique {x y : T.Path} {u : T.Node} (hx : IsTop x u) (hy : IsTop y u) : x = y :=
  Path.ext_pathCone fun t ↦ (hx.mem_iff t).trans (hy.mem_iff t).symm

/-- A bounded path has a least upper bound. -/
theorem exists_isTop {x : T.Path} {u : T.Node} (hu : ∀ t, x ∈ T.pathCone t → T.Prefix t u) :
    ∃ v, IsTop x v := by
  obtain ⟨v, hv, hmin⟩ := (InvImage.wf T.height wellFounded_lt).has_min
    {v | ∀ t, x ∈ T.pathCone t → T.Prefix t v} ⟨u, hu⟩
  replace hmin : ∀ w, (∀ t, x ∈ T.pathCone t → T.Prefix t w) → T.height v ≤ T.height w :=
    fun w hw ↦ not_lt.1 (hmin w hw)
  refine ⟨v, hv, fun w hw ↦ ⟨hmin w hw, fun a ha ↦ ?_⟩⟩
  obtain ⟨s, hs, has⟩ : ∃ s, x ∈ T.pathCone s ∧ a < T.height s := by
    by_contra! hn
    obtain ⟨r, hr, hrv⟩ := T.initial v a ha.le
    exact ha.not_ge (hr ▸ hmin r fun s hs ↦ prefix_of_height_le (hv s hs) hrv (hr ▸ hn s hs))
  exact ((hv s hs).2 a has).symm.trans ((hw s hs).2 a has)

/-- A neighbourhood of a path contains all paths through some node of it which miss every
upper bound. -/
theorem exists_pathCone {x : T.Path} {U : Set T.Path} (hU : IsOpen U) (hx : x ∈ U) :
    ∃ t, x ∈ T.pathCone t ∧ ∀ y ∈ T.pathCone t,
      (∀ u, (∀ s, x ∈ T.pathCone s → T.Prefix s u) → y ∉ T.pathCone u) → y ∈ U := by
  classical
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨I, B, hB, hI⟩ := isOpen_pi_iff.1 hV x.val hx
  have hfin : ∃ t, x ∈ T.pathCone t ∧ ∀ s ∈ I, ∀ y ∈ T.pathCone t,
      (∀ u, (∀ s, x ∈ T.pathCone s → T.Prefix s u) → y ∉ T.pathCone u) →
        (y ∈ T.pathCone s ↔ x ∈ T.pathCone s) := by
    clear hB hI
    induction I using Finset.induction_on with
    | empty => exact ⟨T.root, x.property.root, by simp⟩
    | insert s I _ ih =>
      obtain ⟨t, ht, hI⟩ := ih
      obtain ⟨r, hr, hs⟩ : ∃ r, x ∈ T.pathCone r ∧ ∀ y ∈ T.pathCone r,
          (∀ u, (∀ s, x ∈ T.pathCone s → T.Prefix s u) → y ∉ T.pathCone u) →
            (y ∈ T.pathCone s ↔ x ∈ T.pathCone s) := by
        by_cases hs : x ∈ T.pathCone s
        · exact ⟨s, hs, fun y hy _ ↦ iff_of_true hy hs⟩
        · by_cases hb : ∀ r, x ∈ T.pathCone r → T.Prefix r s
          · exact ⟨T.root, x.property.root, fun y _ hy ↦ iff_of_false (hy s hb) hs⟩
          · push Not at hb
            obtain ⟨r, hr, hrs⟩ := hb
            refine ⟨r, hr, fun y hy _ ↦ iff_of_false (fun hys ↦ ?_) hs⟩
            exact hs (pathCone_anti ((Path.total hys hy).resolve_right hrs) hr)
      obtain ⟨q, hq, htq, hrq⟩ := Path.exists_above ht hr
      refine ⟨q, hq, fun i hi y hy hyu ↦ ?_⟩
      rcases Finset.mem_insert.1 hi with rfl | hi
      · exact hs y (pathCone_anti hrq hy) hyu
      · exact hI i hi y (pathCone_anti htq hy) hyu
  obtain ⟨t, ht, h⟩ := hfin
  refine ⟨t, ht, fun y hy hyu ↦ hI fun s hs ↦ ?_⟩
  rw [Bool.eq_iff_iff.2 (h s hs y hy hyu)]
  exact (hB s hs).2

/-- The path space of a Souslin tree is hereditarily Lindelöf. -/
instance : HereditarilyLindelofSpace T.Path := by
  refine HereditarilyLindelofSpace.of_forall_isOpen fun W _ ↦
    isLindelof_of_countable_subcover fun {ι} U ho hW ↦ ?_
  suffices h : ∃ J : Set ι, J.Countable ∧ ⋃ i, U i ⊆ ⋃ i ∈ J, U i from
    h.imp fun J hJ ↦ ⟨hJ.1, hW.trans hJ.2⟩
  let good : Set T.Node := {t | ∃ J : Set ι, J.Countable ∧ T.pathCone t ⊆ ⋃ i ∈ J, U i}
  let tops : Set T.Node := {u | ∃ x ∈ ⋃ i, U i, IsTop x u}
  let D : Set T.Node := {t | t ∈ good ∨ ∀ u ∈ tops, T.Prefix t u → T.height u ≤ T.height t}
  have hD : ∀ t, ∃ v ∈ D, T.Prefix t v := by
    intro t
    by_cases ht : ∀ u ∈ tops, T.Prefix t u → T.height u ≤ T.height t
    · exact ⟨t, Or.inr ht, T.prefix_refl t⟩
    push Not at ht
    obtain ⟨u, ⟨x, hxU, hxu⟩, htu, hlt⟩ := ht
    obtain ⟨i, hi⟩ := mem_iUnion.1 hxU
    obtain ⟨r, hr, hrU⟩ := exists_pathCone (ho i) hi
    obtain ⟨s, hs, hts, hrs⟩ := Path.exists_above ((hxu.mem_iff t).2 ⟨htu, hlt⟩) hr
    obtain ⟨v, w, hsv, -, hw, -, hd⟩ := Path.exists_sibling hs
    refine ⟨v, Or.inl ⟨{i}, countable_singleton i, fun y hy ↦ mem_iUnion₂.2 ⟨i, rfl, ?_⟩⟩,
      T.prefix_trans hts hsv⟩
    refine hrU y (pathCone_anti (T.prefix_trans hrs hsv) hy) fun u hu hyu ↦ ?_
    rcases Path.total hy (pathCone_anti (hu w hw) hyu) with h | h
    · exact hd w h (T.prefix_refl w)
    · exact hd v (T.prefix_refl v) h
  choose! J hJ hJU using fun t (ht : t ∈ good) ↦ ht
  obtain ⟨d, hd⟩ := T.exists_height_bound (T.minimals_countable D)
  let E : Set T.Node := {u ∈ tops | T.height u ≤ d}
  have hE : ∀ u ∈ tops, ∃ i, ∀ x, IsTop x u → x ∈ U i := by
    rintro u ⟨x, hx, hxu⟩
    obtain ⟨i, hi⟩ := mem_iUnion.1 hx
    exact ⟨i, fun y hy ↦ hy.unique hxu ▸ hi⟩
  choose c hc using hE
  have hEc : E.Countable := (T.countable_height_le d).mono fun _ h ↦ h.2
  refine ⟨(⋃ t ∈ T.minimals good, J t) ∪ ⋃ (u) (hu : u ∈ E), {c u hu.1},
    ((T.minimals_countable good).biUnion fun t ht ↦ hJ t ht.1).union
      (hEc.biUnion fun _ _ ↦ countable_singleton _), fun x hx ↦ ?_⟩
  by_cases hg : ∃ t ∈ good, x ∈ T.pathCone t
  · obtain ⟨t, ht, hxt⟩ := hg
    obtain ⟨m, hm, hmt⟩ := exists_minimal ht
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (hJU m hm.1 (pathCone_anti hmt hxt))
    exact mem_iUnion₂.2 ⟨i, Or.inl (mem_iUnion₂.2 ⟨m, hm, hi⟩), hxi⟩
  push Not at hg
  obtain ⟨i, hi⟩ := mem_iUnion.1 hx
  obtain ⟨r, hr, hrU⟩ := exists_pathCone (ho i) hi
  obtain ⟨u, hu⟩ : ∃ u, IsTop x u := by
    by_contra hn
    refine hg r ⟨{i}, countable_singleton i, fun y hy ↦ mem_iUnion₂.2 ⟨i, rfl, ?_⟩⟩ hr
    exact hrU y hy fun u hu _ ↦ hn (exists_isTop hu)
  have hut : u ∈ tops := ⟨x, hx, hu⟩
  have hle : T.height u ≤ d := by
    by_contra! hlt
    obtain ⟨w, hw, hwu⟩ := T.initial u d hlt.le
    obtain ⟨v, hv, hwv⟩ := hD w
    obtain ⟨m, hm, hmv⟩ := exists_minimal hv
    have hmu := T.prefix_trans (prefix_of_height_le hmv hwv (hw ▸ hd m hm)) hwu
    have hmlt := (hd m hm).trans_lt hlt
    rcases hm.1 with h | h
    · exact hg m h ((hu.mem_iff m).2 ⟨hmu, hmlt⟩)
    · exact hmlt.not_ge (h u hut hmu)
  exact mem_iUnion₂.2 ⟨c u hut, Or.inr (mem_iUnion₂.2 ⟨u, ⟨hut, hle⟩, rfl⟩), hc u hut x hu⟩

instance : CompletelyNormalSpace T.Path := by
  have : PerfectlyNormalSpace T.Path :=
    perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace
  infer_instance

variable (T) in
/-- The path space with the sets of paths through the nodes. -/
noncomputable def pathLayer : GruenhageKoszmider.Layer T.Node where
  Pt := T.Path
  cone := T.pathCone
  clopen := isClopen_pathCone
  base := T.root
  root := pathCone_root
  separates _ _ := Path.ext_pathCone

end TopologyByExample.SuslinLine.BinarySouslinTree
