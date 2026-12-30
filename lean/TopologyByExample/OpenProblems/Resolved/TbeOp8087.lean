/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.Independence.Diamond
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.Spaces.CompactHausdorffOstaszewski
public import TopologyByExample.Spaces.LargeRigidTree

/-!
# TBE-OP-8087: a perfectly normal rigid space which is not realcompact, under diamond

`proved` derives the catalogue statement from Jensen's diamond principle, and `consistent`
records the library's certificate that diamond is consistent with ZFC. This is the positive
consistency side only; nothing is claimed about ZFC alone.

The construction works over any uncountable first-countable `T₁` space `X`. At every point of `X`
we hang a tree of finite words. A neighbourhood of a node has to contain its children for almost
all letters, with respect to an ultrafilter attached to that node, and the trace of an open set on
the roots has to be open in `X`. The ultrafilters are those of the rigid tree in
`TopologyByExample.LargeRigidTree`, so that distinct nodes have distinct sets of Rudin--Keisler
predecessors.

Separation is obtained by growing disjoint neighbourhoods up the trees, one level at a time, so the
space is perfectly normal whenever `X` is. The roots form a closed copy of `X`.

For rigidity, the points which are not limits of a nontrivial sequence are the nodes above the
roots and the roots over isolated points. A homeomorphism preserves this class, and on it the
argument for the rigid tree applies. Every remaining root is a limit of its children, which are
fixed, so it is fixed too.

Under diamond we take `X` to be Ostaszewski's space, which is perfectly normal, countably compact
and not compact, hence not realcompact.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.TbeOp8087

open TopologyByExample TopologyByExample.LargeRigidTree

variable (X : Type)

/-- A node is a point of the base together with a word, most recent letter first. -/
def Node : Type := X × List (Letter X)

variable {X}

/-- The child of a node along a letter. -/
def child (p : Node X) (d : Letter X) : Node X := (p.1, d :: p.2)

/-- The root over a point of the base. -/
def root (x : X) : Node X := (x, [])

variable [Uncountable X]

variable (X) in
/-- An injective coding of nodes by nodes of a single tree. -/
def code : Node X ↪ Space X :=
  Classical.choice ((Cardinal.le_def _ _).mp (by
    change #(X × List (Letter X)) ≤ #(Space X)
    have h : #(List (Letter X)) = #X := cardinality X
    rw [cardinality, Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, h,
      Cardinal.mul_eq_self (Cardinal.aleph0_le_mk X)]))

/-- The ultrafilter on the children of a node. -/
def w (p : Node X) : Ultrafilter (Letter X) := u (code X p)

private theorem w_le (p : Node X) :
    (w p : Filter (Letter X)) ≤ base (assign X (code X p)).property.choose :=
  Ultrafilter.of_le _

private theorem images_w (p : Node X) : images (w p) = (assign X (code X p)).val :=
  (assign X (code X p)).property.choose_spec

private theorem tendsto_snd_w (p : Node X) :
    Tendsto Prod.snd (w p : Filter (Letter X)) (cocountable ×ˢ atTop) :=
  tendsto_snd.mono_left (w_le p)

private theorem late (p : Node X) (n : ℕ) : ∀ᶠ d in (w p : Filter (Letter X)), n < d.2.2 :=
  (tendsto_snd_w p).snd.eventually (eventually_gt_atTop n)

variable [TopologicalSpace X]

instance : TopologicalSpace (Node X) where
  IsOpen U := IsOpen (root ⁻¹' U) ∧
    ∀ p ∈ U, ∀ᶠ d in (w p : Filter (Letter X)), child p d ∈ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ Eventually.of_forall fun _ ↦ mem_univ _⟩
  isOpen_inter _ _ hs ht :=
    ⟨hs.1.inter ht.1, fun p hp ↦ (hs.2 p hp.1).and (ht.2 p hp.2)⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun p hp ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun s hs ↦ (hS s hs).1
    · obtain ⟨s, hs, hp⟩ := mem_sUnion.mp hp
      exact ((hS s hs).2 p hp).mono fun _ hd ↦ mem_sUnion.mpr ⟨s, hs, hd⟩

private theorem isOpen_node {U : Set (Node X)} : IsOpen U ↔ IsOpen (root ⁻¹' U) ∧
    ∀ p ∈ U, ∀ᶠ d in (w p : Filter (Letter X)), child p d ∈ U := Iff.rfl

private theorem continuous_root : Continuous (root : X → Node X) :=
  ⟨fun _ h ↦ (isOpen_node.mp h).1⟩

private theorem tendsto_child (p : Node X) : Tendsto (child p) (w p) (𝓝 p) := by
  rw [tendsto_nhds]
  intro U hU hp
  exact (isOpen_node.mp hU).2 p hp

/-- A countable set of nodes is closed as soon as its trace on the roots is. -/
private theorem isClosed_of_countable {C : Set (Node X)} (hC : C.Countable)
    (hr : IsClosed (root ⁻¹' C)) : IsClosed C := by
  rw [← isOpen_compl_iff, isOpen_node]
  refine ⟨hr.isOpen_compl, fun p _ ↦ ?_⟩
  let mid (q : Node X) : X := (List.headD q.2 (p.1, p.1, 0)).2.1
  have h : (mid '' C)ᶜ ∈ (cocountable : Filter X) :=
    mem_cocountable.mpr (by simpa using hC.image mid)
  filter_upwards [(tendsto_snd_w p).fst.eventually h] with d hd
  exact fun hs ↦ hd ⟨child p d, hs, rfl⟩

private theorem isClosed_root : IsClosedEmbedding (root : X → Node X) := by
  refine .of_continuous_injective_isClosedMap continuous_root
    (fun _ _ h ↦ congrArg Prod.fst h) fun F hF ↦ ?_
  have htrace : root ⁻¹' (root '' F) = F :=
    preimage_image_eq _ fun _ _ h ↦ congrArg Prod.fst h
  rw [← isOpen_compl_iff, isOpen_node]
  refine ⟨?_, fun p _ ↦ Eventually.of_forall fun d ↦ ?_⟩
  · rw [preimage_compl, htrace]
    exact hF.isOpen_compl
  · rintro ⟨x, -, h⟩
    exact List.cons_ne_nil _ _ (congrArg Prod.snd h).symm

instance [T1Space X] : T1Space (Node X) := by
  refine ⟨fun p ↦ isClosed_of_countable (countable_singleton p) ?_⟩
  refine Set.Subsingleton.isClosed fun a ha b hb ↦ ?_
  exact congrArg Prod.fst ((mem_singleton_iff.mp ha).trans (mem_singleton_iff.mp hb).symm)

/-! ### Separation -/

/-- Grow a neighbourhood of `F` upwards from a set of roots, staying away from `G`. -/
def grow (U : Set X) (F G : Set (Node X)) (x : X) : List (Letter X) → Prop
  | [] => x ∈ U
  | d :: s => (x, d :: s) ∈ F ∨ grow U F G x s ∧ (x, d :: s) ∉ G

omit [Uncountable X] [TopologicalSpace X] in
private theorem grow_disjoint {U V : Set X} (hUV : Disjoint U V) {F G : Set (Node X)}
    (hFG : Disjoint F G) (x : X) (s : List (Letter X)) (h₁ : grow U F G x s)
    (h₂ : grow V G F x s) : False := by
  induction s with
  | nil => exact hUV.le_bot ⟨h₁, h₂⟩
  | cons d s ih =>
    rcases h₁ with h₁ | ⟨h₁, h₁'⟩
    · rcases h₂ with h₂ | ⟨-, h₂⟩
      · exact hFG.le_bot ⟨h₁, h₂⟩
      · exact h₂ h₁
    · rcases h₂ with h₂ | ⟨h₂, -⟩
      · exact h₁' h₂
      · exact ih h₁ h₂

private theorem isOpen_grow {U V : Set X} (hU : IsOpen U) (hUV : Disjoint U V)
    {F G : Set (Node X)} (hFG : Disjoint F G) (hG : IsClosed G) (hGV : root ⁻¹' G ⊆ V) :
    IsOpen {p : Node X | grow U F G p.1 p.2} := by
  refine isOpen_node.mpr ⟨hU, fun p hp ↦ ?_⟩
  have hpG : p ∉ G := by
    intro hpG
    obtain ⟨x, s⟩ := p
    cases s with
    | nil => exact hUV.le_bot ⟨hp, hGV hpG⟩
    | cons d s => exact grow_disjoint hUV hFG x (d :: s) hp (Or.inl hpG)
  filter_upwards [(isOpen_node.mp hG.isOpen_compl).2 p hpG] with d hd
  exact Or.inr ⟨hp, hd⟩

omit [Uncountable X] [TopologicalSpace X] in
private theorem subset_grow {U : Set X} {F G : Set (Node X)} (hFU : root ⁻¹' F ⊆ U) :
    F ⊆ {p : Node X | grow U F G p.1 p.2} := by
  rintro ⟨x, s⟩ hp
  cases s with
  | nil => exact hFU hp
  | cons d s => exact Or.inl hp

instance [NormalSpace X] : NormalSpace (Node X) := by
  refine ⟨fun F G hF hG hFG ↦ ?_⟩
  obtain ⟨U, V, hU, hV, hFU, hGV, hUV⟩ :=
    normal_separation (hF.preimage continuous_root) (hG.preimage continuous_root)
      (hFG.preimage root)
  refine ⟨_, _, isOpen_grow hU hUV hFG hG hGV, isOpen_grow hV hUV.symm hFG.symm hF hFU,
    subset_grow hFU, subset_grow hGV, ?_⟩
  exact disjoint_left.mpr fun p h₁ h₂ ↦ grow_disjoint hUV hFG p.1 p.2 h₁ h₂

/-- The `n`-th neighbourhood of a closed set `F`. -/
def shrink (V : Set X) (F : Set (Node X)) (n : ℕ) (x : X) : List (Letter X) → Prop
  | [] => x ∈ V
  | d :: s => (x, d :: s) ∈ F ∨ shrink V F n x s ∧ n < d.2.2

instance [PerfectlyNormalSpace X] : PerfectlyNormalSpace (Node X) where
  closed_gdelta F hF := by
    obtain ⟨V, hV, hVF⟩ :=
      isGδ_iff_eq_iInter_nat.mp (hF.preimage continuous_root).isGδ
    have hsub (n : ℕ) : root ⁻¹' F ⊆ V n := hVF ▸ iInter_subset V n
    let O (n : ℕ) : Set (Node X) := {p | shrink (V n) F n p.1 p.2}
    have hO (n : ℕ) : IsOpen (O n) := by
      refine isOpen_node.mpr ⟨hV n, fun p hp ↦ ?_⟩
      exact (late p n).mono fun d hd ↦ Or.inr ⟨hp, hd⟩
    have he : F = ⋂ n, O n := by
      refine Subset.antisymm (subset_iInter fun n ↦ ?_) fun p hp ↦ ?_
      · rintro ⟨x, s⟩ hp
        cases s with
        | nil => exact hsub n hp
        | cons d s => exact Or.inl hp
      · obtain ⟨x, s⟩ := p
        cases s with
        | nil =>
          have hx : x ∈ root ⁻¹' F := by
            rw [hVF]
            exact mem_iInter.mpr fun n ↦ mem_iInter.mp hp n
          exact hx
        | cons d s =>
          exact (mem_iInter.mp hp d.2.2).resolve_right fun h ↦ lt_irrefl _ h.2
    rw [he]
    exact .iInter_of_isOpen hO

/-! ### Rigidity -/

/-- The nodes above the roots, together with the roots over isolated points. -/
def Good (p : Node X) : Prop := p.2 ≠ [] ∨ IsOpen ({p.1} : Set X)

/-- The node together with the descendants through a set of letters. -/
def cone (p : Node X) (S : Set (Letter X)) : Set (Node X) :=
  insert p {q | q.1 = p.1 ∧ ∃ d ∈ S, d :: p.2 <:+ q.2}

private theorem isOpen_cone {p : Node X} (hp : Good p) {S : Set (Letter X)} (hS : S ∈ w p) :
    IsOpen (cone p S) := by
  refine isOpen_node.mpr ⟨?_, ?_⟩
  · obtain ⟨x, s⟩ := p
    by_cases hs : s = []
    · subst hs
      have h : root ⁻¹' cone (x, []) S = {x} := by
        ext y
        constructor
        · rintro (h | ⟨-, d, -, h⟩)
          · exact congrArg Prod.fst h
          · exact absurd (List.eq_nil_of_suffix_nil h) (List.cons_ne_nil _ _)
        · rintro rfl
          exact Or.inl rfl
      rw [h]
      exact hp.resolve_left fun h ↦ h rfl
    · have h : root ⁻¹' cone (x, s) S = ∅ := by
        refine eq_empty_of_forall_notMem fun y hy ↦ ?_
        rcases hy with h | ⟨-, d, -, h⟩
        · exact hs (congrArg Prod.snd h).symm
        · exact absurd (List.eq_nil_of_suffix_nil h) (List.cons_ne_nil _ _)
      rw [h]
      exact isOpen_empty
  · rintro q (rfl | ⟨h1, d, hd, hq⟩)
    · exact (show ∀ᶠ d in (w q : Filter (Letter X)), d ∈ S from hS).mono
        fun d hd ↦ Or.inr ⟨rfl, d, hd, List.suffix_refl _⟩
    · exact Eventually.of_forall fun e ↦
        Or.inr ⟨h1, d, hd, hq.trans (List.suffix_cons _ _)⟩

private theorem not_tendsto_of_good {p : Node X} (hp : Good p) (z : ℕ → Node X)
    (hz : ∀ n, z n ≠ p) (ht : Tendsto z atTop (𝓝 p)) : False := by
  have ho : IsOpen (cone p univ) := isOpen_cone hp univ_mem
  obtain ⟨N, hN⟩ := eventually_atTop.mp
    (ht.eventually (ho.mem_nhds (mem_insert _ _)))
  let C : Set (Node X) := range fun n ↦ z (n + N)
  have hC : IsClosed C := by
    refine isClosed_of_countable (countable_range _) ?_
    have h : root ⁻¹' C = ∅ := by
      refine eq_empty_of_forall_notMem fun x ↦ ?_
      rintro ⟨n, hn⟩
      rcases hN (n + N) (Nat.le_add_left _ _) with h | ⟨-, d, -, h⟩
      · exact hz _ h
      · have h2 : (z (n + N)).2 = [] := congrArg Prod.snd hn
        rw [h2] at h
        exact List.cons_ne_nil _ _ (List.eq_nil_of_suffix_nil h)
    rw [h]
    exact isClosed_empty
  have hpC : p ∉ C := fun ⟨n, hn⟩ ↦ hz _ hn
  obtain ⟨M, hM⟩ := eventually_atTop.mp (ht.eventually (hC.isOpen_compl.mem_nhds hpC))
  exact hM (M + N) (Nat.le_add_right _ _) ⟨M, rfl⟩

private theorem exists_seq_of_not_good [FirstCountableTopology X] {p : Node X}
    (hp : ¬Good p) : ∃ z : ℕ → Node X, (∀ n, z n ≠ p) ∧ Tendsto z atTop (𝓝 p) := by
  obtain ⟨x, s⟩ := p
  obtain ⟨hs, hx⟩ := not_or.mp hp
  obtain rfl : s = [] := not_not.mp hs
  have hc : x ∈ closure ({x}ᶜ : Set X) := by
    rw [mem_closure_iff]
    intro o ho hxo
    by_contra h
    apply hx
    have he : o = {x} := by
      refine Subset.antisymm (fun y hy ↦ ?_) (singleton_subset_iff.mpr hxo)
      by_contra hne
      exact h ⟨y, hy, hne⟩
    exact he ▸ ho
  obtain ⟨z, hz, ht⟩ := mem_closure_iff_seq_limit.mp hc
  exact ⟨fun n ↦ root (z n), fun n h ↦ hz n (congrArg Prod.fst h),
    (continuous_root.tendsto x).comp ht⟩

private theorem good_map [FirstCountableTopology X] (h : Node X ≃ₜ Node X)
    {p : Node X} (hp : Good p) : Good (h p) := by
  by_contra hn
  obtain ⟨z, hz, ht⟩ := exists_seq_of_not_good hn
  refine not_tendsto_of_good hp (fun n ↦ h.symm (z n)) (fun n he ↦ hz n ?_) ?_
  · change h.symm (z n) = p at he
    rw [← he, h.apply_symm_apply]
  · have := (h.symm.continuous.tendsto (h p)).comp ht
    rwa [h.symm_apply_apply] at this

private theorem images_subset [FirstCountableTopology X] (h : Node X ≃ₜ Node X)
    {p : Node X} (hp : Good p) : images (w (h p)) ⊆ images (w p) := by
  let proj (d : Letter X) : Letter X :=
    @Classical.epsilon _ ⟨d⟩ fun e ↦ e :: (h p).2 <:+ (h (child p d)).2
  have hmap : (w p).map proj = w (h p) := by
    apply Ultrafilter.eq_of_le
    intro S hS
    apply Ultrafilter.mem_map.mpr
    have ho := (isOpen_cone (good_map h hp) hS).preimage h.continuous
    filter_upwards [(isOpen_node.mp ho).2 p (mem_insert _ _)] with d hd
    rcases hd with he | ⟨-, e, he, hz⟩
    · exact absurd (congrArg (fun q : Node X ↦ q.2.length) (h.injective he))
        (Nat.succ_ne_self _)
    have hs : proj d :: (h p).2 <:+ (h (child p d)).2 :=
      Classical.epsilon_spec (p := fun e ↦ e :: (h p).2 <:+ (h (child p d)).2) ⟨e, hz⟩
    have heq : proj d = e := by
      rcases List.suffix_or_suffix_of_suffix hs hz with hh | hh
      · exact (List.cons.inj (hh.eq_of_length rfl)).1
      · exact (List.cons.inj (hh.eq_of_length rfl)).1.symm
    change proj d ∈ S
    rwa [heq]
  rintro v ⟨g, rfl⟩
  change (w (h p)).map g ∈ images (w p)
  rw [← hmap, Ultrafilter.map_map]
  exact ⟨_, rfl⟩

private theorem fixed_of_good [FirstCountableTopology X] (h : Node X ≃ₜ Node X)
    {p : Node X} (hp : Good p) : h p = p := by
  apply (code X).injective
  apply (assign X).injective
  apply Subtype.ext
  rw [← images_w, ← images_w]
  refine (images_subset h hp).antisymm ?_
  simpa using images_subset h.symm (good_map h hp)

instance [T1Space X] [FirstCountableTopology X] [NormalSpace X] : RigidSpace (Node X) := by
  refine ⟨fun h ↦ Homeomorph.ext fun p ↦ ?_⟩
  have h1 : Tendsto (fun d ↦ h (child p d)) (w p) (𝓝 (h p)) :=
    (h.continuous.tendsto p).comp (tendsto_child p)
  have h2 : (fun d ↦ h (child p d)) = child p :=
    funext fun d ↦ fixed_of_good h (Or.inl (List.cons_ne_nil _ _))
  rw [h2] at h1
  exact tendsto_nhds_unique h1 (tendsto_child p)

/-! ### The example -/

/-- The catalogue statement follows from any uncountable, first-countable, perfectly normal `T₁`
space which is not realcompact. -/
theorem of_base (X : Type) [TopologicalSpace X] [Uncountable X] [T1Space X]
    [FirstCountableTopology X] [PerfectlyNormalSpace X] (hX : ¬RealcompactSpace X) :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8087 :=
  ⟨Node X, inferInstance, inferInstance, inferInstance, fun _ ↦
    hX (RealcompactSpace.of_closedEmbedding isClosed_root)⟩

/-- Jensen's diamond principle implies that there is a perfectly normal rigid space which is not
realcompact. -/
theorem proved (h : OrdinalCombinatorics.Diamond) :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8087 := by
  have : Uncountable (Ostaszewski.OstaszewskiSpace h) := by
    rw [← Cardinal.aleph0_lt_mk_iff, Ostaszewski.cardinal_ostaszewskiSpace]
    exact Cardinal.aleph0_lt_aleph_one
  refine of_base (Ostaszewski.OstaszewskiSpace h) fun _ ↦ ?_
  exact Ostaszewski.not_compactSpace_ostaszewskiSpace h RealcompactSpace.compactSpace

/-- The hypothesis of `proved` is consistent with ZFC. -/
def consistent : TopologyByExample.Forcing.ConsistentWithZFC OrdinalCombinatorics.Diamond :=
  TopologyByExample.Forcing.diamondIndependentOfZFC.toConsistentWithZFC

end TopologyByExample.OpenProblems.Resolved.TbeOp8087
