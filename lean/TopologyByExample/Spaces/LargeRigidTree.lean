/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Order.Filter.Ultrafilter.Cardinality
public import Mathlib.Order.Filter.Cocardinal
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.Category

/-!
# A rigid zero-dimensional tree of each uncountable cardinality

The nodes are finite lists. Openness at a node means that the children belonging to the
open set are large for its ultrafilter. Following J. E. Vaughan, *Two spaces homeomorphic
to Seq(p)*, Comment. Math. Univ. Carolin. 42 (2001), 209–218, formula (1) and Lemma 2.2,
projection to the first child shows that continuous injections take a node to one with
a Rudin–Keisler smaller or equal ultrafilter.

For homeomorphisms the inverse gives the reverse inequality. We distinguish the nodes
by the sets of ultrafilters obtainable by pushforward. A cardinality bound gives enough
different sets even with prescribed behavior on two coordinates of the alphabet.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.LargeRigidTree

/-- The first coordinate distinguishes labels, the second avoids countable sets
and the last tends to infinity. -/
abbrev Letter (A : Type) := A × A × ℕ

/-- Nodes of the tree, with the most recent letter at the front. -/
def Space (A : Type) := List (Letter A)

variable (A : Type) [Uncountable A]

private theorem mk_letter : #(Letter A) = #A := by
  rw [Letter, mk_prod, mk_prod, lift_id, lift_id, lift_id, mk_nat,
    mul_eq_left (aleph0_le_mk A) (aleph0_le_mk A) aleph0_ne_zero, mul_eq_self (aleph0_le_mk A)]

/-- The tree has the same cardinality as its index set. -/
theorem cardinality : #(Space A) = #A :=
  (mk_list_eq_mk (Letter A)).trans (mk_letter A)

/-- There are uncountably many nodes. -/
instance uncountable : Uncountable (Space A) := by
  constructor
  intro h
  exact (aleph0_lt_mk (α := A)).not_ge ((cardinality A) ▸ (mk_le_aleph0 (α := Space A)))

variable {A}

/-- The filter extended to obtain a label with first projection `v`. -/
def base (v : Ultrafilter A) : Filter (Letter A) :=
  (v : Filter A) ×ˢ ((cocountable : Filter A) ×ˢ (atTop : Filter ℕ))

instance (v : Ultrafilter A) : (base v).NeBot := by
  have : (cocountable : Filter A).NeBot := by
    rw [neBot_iff]
    intro h
    have he : (∅ : Set A) ∈ cocountable := h.symm ▸ (show (∅ : Set A) ∈ (⊥ : Filter A) by simp)
    exact not_countable_univ (α := A) (by simpa using mem_cocountable.mp he)
  unfold base
  infer_instance

/-- The set of ultrafilters on `A` obtainable as images of a given label. -/
def images (u : Ultrafilter (Letter A)) : Set (Ultrafilter A) :=
  range fun g : Letter A → A ↦ u.map g

/-- The possible image sets of labels extending the prescribed filters. -/
def labels (A : Type) [Uncountable A] : Set (Set (Ultrafilter A)) :=
  range fun v : Ultrafilter A ↦ images (Ultrafilter.of (base v))

private theorem fst_eq (v : Ultrafilter A) :
    (Ultrafilter.of (base v)).map Prod.fst = v :=
  Ultrafilter.eq_of_le (tendsto_fst.mono_left (Ultrafilter.of_le (base v)))

/-- Every node can be given a different set of images. -/
theorem many_labels : #(Space A) ≤ #(labels A) := by
  have cover : (⋃ s : labels A, s.val) = univ := by
    apply eq_univ_of_forall
    intro v
    exact mem_iUnion.mpr ⟨⟨_, v, rfl⟩, Prod.fst, fst_eq v⟩
  have small : ∀ s : labels A, #s.val ≤ 2 ^ #A := by
    rintro ⟨s, v, rfl⟩
    apply (mk_range_le (f := fun g : Letter A → A ↦ (Ultrafilter.of (base v)).map g)).trans
    rw [mk_arrow, lift_id, lift_id, mk_letter, power_self_eq (aleph0_le_mk A)]
  by_contra! h
  rw [cardinality] at h
  have hc := mk_iUnion_le fun s : labels A ↦ s.val
  rw [cover, mk_univ, mk_ultrafilter_of_infinite] at hc
  apply (cantor (2 ^ #A)).not_ge
  apply hc.trans
  exact (mul_le_mul' (h.le.trans (cantor _).le) (ciSup_le' small)).trans_eq
    (mul_eq_self ((aleph0_le_mk A).trans (cantor _).le))

/-- Assign labels to the nodes using pairwise distinct sets of pushforwards. -/
def assign (A : Type) [Uncountable A] : Space A ↪ labels A :=
  Classical.choice ((le_def _ _).mp many_labels)

/-- The ultrafilter at a node. -/
def u (x : Space A) : Ultrafilter (Letter A) :=
  Ultrafilter.of (base (assign A x).property.choose)

private theorem images_eq (x : Space A) : images (u x) = (assign A x).val :=
  (assign A x).property.choose_spec

private theorem tendsto_snd_u (x : Space A) :
    Tendsto Prod.snd (u x : Filter (Letter A)) (cocountable ×ˢ atTop) :=
  tendsto_snd.mono_left (Ultrafilter.of_le (base _))

private theorem late (x : Space A) (n : ℕ) :
    ∀ᶠ d in (u x : Filter (Letter A)), n < d.2.2 :=
  (tendsto_snd_u x).snd.eventually (eventually_gt_atTop n)

/-- Openness is tested on immediate children. -/
def TreeOpen (U : Set (Space A)) : Prop :=
  ∀ x ∈ U, ∀ᶠ d in (u x : Filter (Letter A)), d :: x ∈ U

instance : TopologicalSpace (Space A) where
  IsOpen := TreeOpen
  isOpen_univ := fun _ _ ↦ Eventually.of_forall fun _ ↦ mem_univ _
  isOpen_inter := fun _ _ hs ht x hx ↦ (hs x hx.1).and (ht x hx.2)
  isOpen_sUnion := by
    intro S hS x hx
    obtain ⟨s, hs, hx⟩ := mem_sUnion.mp hx
    exact (hS s hs x hx).mono fun _ hd ↦ mem_sUnion.mpr ⟨s, hs, hd⟩

/-- Characterization of the tree topology. -/
theorem isOpen_iff {U : Set (Space A)} : IsOpen U ↔ TreeOpen U := Iff.rfl

/-- The first letter beyond the given node, with a default outside its proper descendants. -/
def project (y z : Space A) : Letter A :=
  Classical.epsilon fun d ↦ d :: y <:+ z

private theorem project_eq {d : Letter A} {y z : Space A} (h : d :: y <:+ z) :
    project y z = d := by
  have hp : project y z :: y <:+ z :=
    Classical.epsilon_spec (show ∃ e : Letter A, e :: y <:+ z from ⟨d, h⟩)
  rcases List.suffix_or_suffix_of_suffix hp h with he | he
  · exact (List.cons.inj (he.eq_of_length rfl)).1
  exact (List.cons.inj (he.eq_of_length rfl)).1.symm

private theorem test_open (y : Space A) {S : Set (Letter A)} (hs : S ∈ u y) :
    IsOpen (insert y {z : Space A | ∃ d ∈ S, d :: y <:+ z}) := by
  apply isOpen_iff.mpr
  rintro z (rfl | ⟨d, hd, hz⟩)
  · exact (show ∀ᶠ d in (u z : Filter (Letter A)), d ∈ S from hs).mono
      fun d hd ↦ Or.inr ⟨d, hd, by rfl⟩
  exact Eventually.of_forall fun e ↦ Or.inr ⟨d, hd, hz.trans (List.suffix_cons _ _)⟩

omit [Uncountable A] in
private theorem child_ne (x : Space A) (d : Letter A) : d :: x ≠ x := by
  intro h
  exact Nat.succ_ne_self (List.length x) (congrArg List.length h)

private theorem project_map {h : Space A → Space A} (hc : Continuous h)
    (hi : Function.Injective h) (x : Space A) :
    (u x).map (fun d ↦ project (h x) (h (d :: x))) = u (h x) := by
  apply Ultrafilter.eq_of_le
  intro S hs
  apply Ultrafilter.mem_map.mpr
  have ho := (test_open (h x) hs).preimage hc
  filter_upwards [isOpen_iff.mp ho x (mem_insert _ _)] with d hd
  rcases hd with he | ⟨e, he, hz⟩
  · exact (hi.ne (child_ne x d) he).elim
  change project (h x) (h (d :: x)) ∈ S
  rwa [project_eq hz]

private theorem images_subset (h : Space A ≃ₜ Space A) (x : Space A) :
    images (u (h x)) ⊆ images (u x) := by
  rintro v ⟨g, rfl⟩
  change (u (h x)).map g ∈ images (u x)
  rw [← project_map h.continuous h.injective x, Ultrafilter.map_map]
  exact ⟨_, rfl⟩

/-- Every homeomorphism preserves the full set of pushforwards at each node. -/
instance rigid : RigidSpace (Space A) := by
  constructor
  intro h
  apply Homeomorph.ext
  intro x
  apply (assign A).injective
  apply Subtype.ext
  rw [← images_eq, ← images_eq]
  exact (images_subset h x).antisymm (by simpa using images_subset h.symm (h x))

/-- The row of the most recent letter, with row zero reserved for the root. -/
def row : Space A → ℕ
  | [] => 0
  | d :: _ => d.2.2 + 1

/-- Every set of bounded rows is closed. -/
theorem isClosed_of_bounded {S : Set (Space A)} (n : ℕ) (h : ∀ x ∈ S, row x ≤ n) :
    IsClosed S := by
  apply isOpen_compl_iff.mp
  apply isOpen_iff.mpr
  intro x _
  filter_upwards [late x n] with d hd
  intro hs
  exact hd.not_ge (Nat.le_of_succ_le (h _ hs))

/-- Every countable set is closed since the middle coordinate avoids countably many values. -/
theorem isClosed_of_countable {S : Set (Space A)} (hS : S.Countable) : IsClosed S := by
  let mid (x : Space A) := (List.headD x (Classical.arbitrary _)).2.1
  have h : (mid '' S)ᶜ ∈ (cocountable : Filter A) :=
    mem_cocountable.mpr (by simpa using hS.image mid)
  apply isOpen_compl_iff.mp
  apply isOpen_iff.mpr
  intro x _
  filter_upwards [(tendsto_snd_u x).fst.eventually h] with d hd
  exact fun hs ↦ hd ⟨d :: x, hs, rfl⟩

/-- Singletons are closed. -/
instance t1 : T1Space (Space A) :=
  ⟨fun x ↦ isClosed_of_countable (countable_singleton x)⟩

/-- Prune a cone by keeping only the paths within the given open neighborhood. -/
instance zeroDimensional : ZeroDimensionalSpace (Space A) := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  apply TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds
    (fun (U : Set (Space A)) (h : IsClopen U) ↦ h.isOpen)
  intro x U hx hU
  let V : Set (Space A) := {z | x <:+ z ∧ ∀ y : Space A, x <:+ y → y <:+ z → y ∈ U}
  have hv : V ⊆ U := fun z hz ↦ hz.2 z hz.1 (by rfl)
  refine ⟨V, ⟨?_, ?_⟩, ⟨by rfl, ?_⟩, hv⟩
  · apply isOpen_compl_iff.mp
    apply isOpen_iff.mpr
    intro z hz
    filter_upwards [late z (row x)] with d hd
    intro h
    rcases List.suffix_cons_iff.mp h.1 with he | he
    · rw [he] at hd
      exact Nat.not_succ_lt_self hd
    exact hz ⟨he, fun y hxy hyz ↦ h.2 y hxy (hyz.trans (List.suffix_cons _ _))⟩
  · apply isOpen_iff.mpr
    intro z hz
    filter_upwards [isOpen_iff.mp hU z (hv hz)] with d hd
    refine ⟨hz.1.trans (List.suffix_cons _ _), ?_⟩
    intro y hxy hy
    rcases List.suffix_cons_iff.mp hy with he | he
    · exact he.symm ▸ hd
    exact hz.2 y hxy he
  · intro y hxy hyx
    exact hxy.eq_of_length (le_antisymm hxy.length_le hyx.length_le) ▸ hx

/-- There are no isolated points. -/
theorem not_isOpen_singleton (x : Space A) : ¬IsOpen ({x} : Set (Space A)) := by
  intro h
  obtain ⟨d, hd⟩ := (isOpen_iff.mp h x rfl).exists
  exact child_ne x d hd

private theorem closure_compl (x : Space A) : x ∈ closure ({x}ᶜ : Set (Space A)) := by
  apply mem_closure_iff.mpr
  intro U ho hx
  obtain ⟨d, hd⟩ := (isOpen_iff.mp ho x hx).exists
  exact ⟨d :: x, hd, child_ne x d⟩

variable (A)

/-- The tree is crowded and every countable subset is closed. -/
theorem not_countablyTight : ¬CountablyTightSpace (Space A) := by
  intro h
  obtain ⟨C, hsub, hc, hx⟩ := h.out _ _ (closure_compl ([] : Space A))
  rw [(isClosed_of_countable hc).closure_eq] at hx
  exact hsub hx rfl

/-- A Lindelöf tree would be covered by countably many countable initial rows. -/
theorem not_lindelof : ¬LindelofSpace (Space A) := by
  intro h
  let S (n : ℕ) := {x : Space A | row x ≤ n}
  have hc (n : ℕ) : (S n).Countable := by
    apply (isClosed_of_bounded n (S := S n) fun _ h ↦ h).isLindelof.countable_of_isDiscrete
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    intro y hy
    refine ⟨(S n \ {y})ᶜ, (isClosed_of_bounded n (S := S n \ {y}) fun _ h ↦ h.1).isOpen_compl, ?_⟩
    ext z
    by_cases he : z = y
    · simpa [he] using hy
    simp [he]
  apply not_countable_univ (α := Space A)
  apply (countable_iUnion hc).mono
  exact fun x _ ↦ mem_iUnion.mpr ⟨row x, le_refl (row x)⟩

/-- The root has uncountably many disjoint nonempty open child cones. -/
theorem not_ccc :
    ¬(∀ S : Set (Set (Space A)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) := by
  intro h
  let cone (a : A) : Set (Space A) := {x | [(a, a, 0)] <:+ x}
  have ho (a : A) : IsOpen (cone a) := by
    apply isOpen_iff.mpr
    exact fun _ hx ↦ Eventually.of_forall fun _ ↦ hx.trans (List.suffix_cons _ _)
  have hm (a : A) : [(a, a, 0)] ∈ cone a := List.suffix_refl _
  have he {a b : A} {x : Space A} (ha : x ∈ cone a) (hb : x ∈ cone b) : a = b :=
    congrArg Prod.fst ((project_eq ha).symm.trans (project_eq hb))
  have hd : (range cone).PairwiseDisjoint id := by
    apply pairwiseDisjoint_range_iff.mpr
    exact fun _ _ hne ↦ disjoint_left.mpr fun _ ha hb ↦ hne (congrArg cone (he ha hb))
  have hi : Function.Injective cone := fun a b hab ↦ he (hm a) (hab ▸ hm a)
  have hc := h (range cone) (by rintro _ ⟨a, rfl⟩; exact ⟨ho a, _, hm a⟩) hd
  apply not_countable_univ (α := A)
  apply (hc.preimage hi).mono
  exact fun a _ ↦ ⟨a, rfl⟩

/-- The initial rows form a countable cover by nowhere dense sets. -/
theorem meagre : IsMeagre (univ : Set (Space A)) := by
  let S (n : ℕ) := {x : Space A | row x ≤ n}
  have hn (n : ℕ) : IsNowhereDense (S n) := by
    rw [IsNowhereDense, (isClosed_of_bounded n (S := S n) fun _ h ↦ h).closure_eq]
    apply Set.not_nonempty_iff_eq_empty.mp
    rintro ⟨x, hx⟩
    obtain ⟨d, hd, hy⟩ := ((late x n).and (isOpen_iff.mp isOpen_interior x hx)).exists
    exact hd.not_ge (Nat.le_of_succ_le (interior_subset (s := S n) hy))
  apply (isMeagre_iUnion fun n ↦ (hn n).isMeagre).mono
  exact fun x _ ↦ mem_iUnion.mpr ⟨row x, le_refl (row x)⟩

variable {A}

/-- An infinite compact set would contain a countably infinite closed discrete subspace. -/
instance anticompact : AnticompactSpace (Space A) := by
  constructor
  intro K hk
  by_contra hinf
  obtain ⟨s, hs, hc, hi⟩ := Set.Infinite.exists_subset_countable_infinite hinf
  apply hi
  apply (hk.of_isClosed_subset (isClosed_of_countable hc) hs).finite
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  intro y hy
  have h := isClosed_of_countable (hc.mono (sdiff_subset (t := {y})))
  refine ⟨_, h.isOpen_compl, ?_⟩
  ext z
  by_cases he : z = y
  · simpa [he] using hy
  simp [he]

/-- Every convergent sequence is eventually constant. -/
instance sequentiallyDiscrete : SequentiallyDiscreteSpace (Space A) :=
  AnticompactSpace.sequentiallyDiscreteSpace

/-- The ultrafilter at each boundary node concentrates on the closure of an open set. -/
instance extremallyDisconnected : ExtremallyDisconnected (Space A) := by
  constructor
  intro U hU
  apply isOpen_iff.mpr
  intro x hx
  by_cases h : x ∈ U
  · exact (isOpen_iff.mp hU x h).mono fun _ hd ↦ subset_closure (s := U) hd
  by_contra hn
  have ho : IsOpen (insert x (closure U)ᶜ) := by
    apply isOpen_iff.mpr
    rintro y (he | hy)
    · subst y
      have hb : ∀ᶠ d in (u x : Filter (Letter A)), d :: x ∉ closure U :=
        Ultrafilter.compl_mem_iff_notMem.mpr hn
      exact hb.mono fun _ hd ↦ Or.inr hd
    exact (isOpen_iff.mp isClosed_closure.isOpen_compl y hy).mono fun _ hd ↦ Or.inr hd
  obtain ⟨y, hy, hyU⟩ := (mem_closure_iff (s := U)).mp hx _ ho (mem_insert _ _)
  rcases hy with rfl | hy
  · exact h hyU
  exact hy (subset_closure hyU)

/-- Every subset of the tree is a countable intersection of open sets. -/
theorem isGdelta (S : Set (Space A)) : IsGδ S := by
  let V (n : ℕ) := {x : Space A | x ∈ S ∨ n < row x}
  have ho (n : ℕ) : IsOpen (V n) := by
    apply isOpen_iff.mpr
    intro x _
    exact (late x n).mono fun _ hd ↦ Or.inr (Nat.lt_succ_of_lt hd)
  have he : S = ⋂ n, V n := by
    ext x
    exact ⟨fun hx ↦ mem_iInter.mpr fun _ ↦ Or.inl hx,
      fun hx ↦ (show x ∈ S ∨ row x < row x from mem_iInter.mp hx (row x)).resolve_right
        (lt_irrefl _)⟩
  exact he.symm ▸ IsGδ.iInter_of_isOpen ho

/-- A well-ordered set converging to the root from outside would have a countable cofinal
subset by the row coordinate. That subset is closed. -/
theorem not_radial (A : Type) [Uncountable A] : ¬RadialSpace (Space A) := by
  intro h
  let x : Space A := []
  obtain ⟨S, hn, hl, _, hs, ht⟩ := h.out _ _ (closure_compl x)
  obtain ⟨V, ho, hc, he⟩ := isGdelta ({x} : Set (Space A))
  have hv (i : V) : ∃ a : S, ∀ b : S, a ≤ b → b.val ∈ i.val := by
    have hi : x ∈ i.val := sInter_subset_of_mem i.property (he ▸ (mem_singleton x))
    exact eventually_atTop.mp (ht.eventually ((ho _ i.property).eventually_mem hi))
  choose f hf using hv
  let C := range fun i : V ↦ (f i).val
  have : Countable V := hc.to_subtype
  have hC : IsClosed C := isClosed_of_countable (countable_range _)
  have hx : x ∈ Cᶜ := by
    rintro ⟨i, hi⟩
    exact hs (f i).property hi
  obtain ⟨a, ha⟩ := eventually_atTop.mp (ht.eventually (hC.isOpen_compl.eventually_mem hx))
  apply hs a.property
  rw [he]
  refine mem_sInter.mpr fun U hU ↦ ?_
  let i : V := ⟨U, hU⟩
  exact hf i a (le_of_not_ge fun hle ↦ ha (f i) hle ⟨i, rfl⟩)

/-! ### Locally constant maps on the tree -/

private def truncate (n : ℕ) (x : Space A) : Space A :=
  List.recOn (motive := fun _ ↦ Space A) x [] fun d y z ↦ if d.2.2 < n then d :: y else z

omit [Uncountable A] in
private theorem truncate_eq {x : Space A} {n : ℕ} (h : row x ≤ n) : truncate n x = x := by
  cases x with
  | nil => rfl
  | cons d x =>
    change (if d.2.2 < n then d :: x else truncate n x) = _
    exact ite_eq_left h

/-- Truncations taking values in the discrete set of nodes separate points. -/
instance submetrizable : SubmetrizableSpace (Space A) := by
  let f (x : Space A) (n : ℕ) : WithTopology (Space A) ⊥ :=
    WithTopology.toTopology ⊥ (truncate n x)
  have hi : Function.Injective f := by
    intro x y he
    let n := max (row x) (row y)
    have h : truncate n x = truncate n y :=
      congrArg WithTopology.ofTopology (congrFun he n)
    exact (truncate_eq (le_max_left _ _)).symm.trans (h.trans (truncate_eq (le_max_right _ _)))
  have hc : Continuous f := by
    apply continuous_pi
    intro n
    apply IsLocallyConstant.continuous
    intro S
    apply isOpen_iff.mpr
    intro x hx
    filter_upwards [late x n] with d hd
    have he : truncate n (d :: x) = truncate n x := ite_eq_right hd.le.not_gt
    change WithTopology.toTopology ⊥ (truncate n (d :: x)) ∈ S
    rwa [he]
  refine ⟨⟨_, continuous_iff_le_induced.mp hc, ?_⟩⟩
  exact @IsEmbedding.metrizableSpace _ _ (TopologicalSpace.induced f inferInstance) _ _ _
    (IsEmbedding.induced hi)

open Classical in
private def index {ι : Type} [Nonempty ι] (U : ι → Set (Space A)) (x : Space A) : ι :=
  List.recOn (motive := fun _ ↦ ι) x (Classical.epsilon fun i ↦ [] ∈ U i) fun d y i ↦
    if d :: y ∈ U i then i else Classical.epsilon fun j ↦ d :: y ∈ U j

omit [Uncountable A] in
private theorem mem_index {ι : Type} [Nonempty ι] (U : ι → Set (Space A)) (x : Space A)
    (hx : ∃ i, x ∈ U i) : x ∈ U (index U x) := by
  classical
  cases x with
  | nil => exact Classical.epsilon_spec hx
  | cons d x =>
    change d :: x ∈ U (if d :: x ∈ U (index U x) then index U x else
      Classical.epsilon fun j ↦ d :: x ∈ U j)
    split
    · assumption
    exact Classical.epsilon_spec hx

private theorem open_index {ι : Type} [Nonempty ι] {U : ι → Set (Space A)}
    (ho : ∀ i, IsOpen (U i)) (i : ι) :
    IsOpen {x : Space A | x ∈ U i ∧ index U x = i} := by
  classical
  apply isOpen_iff.mpr
  rintro x ⟨hx, he⟩
  filter_upwards [isOpen_iff.mp (ho i) x hx] with d hd
  refine ⟨hd, ?_⟩
  change (if d :: x ∈ U (index U x) then index U x else
    Classical.epsilon fun j ↦ d :: x ∈ U j) = i
  rw [he, ite_eq_left hd]

/-- Every subspace admits disjoint open refinements. Assign a node its parent's index
when possible, choosing a fresh index only when the parent index no longer covers it. -/
instance hereditarilyParacompact : HereditarilyParacompactSpace (Space A) := by
  constructor
  intro S
  constructor
  intro ι V ho hc
  rcases isEmpty_or_nonempty ι with hi | hi
  · refine ⟨ι, V, ho, hc, fun _ ↦ ⟨univ, univ_mem, Set.toFinite _⟩, fun i ↦ ⟨i, subset_rfl⟩⟩
  choose U hu he using fun i ↦ isOpen_induced_iff.mp (ho i)
  let T (i : ι) : Set S := {x | x.val ∈ U i ∧ index U x.val = i}
  have ht (i : ι) : IsOpen (T i) := (open_index hu i).preimage continuous_subtypeVal
  have hm (x : S) : x ∈ T (index U x.val) := by
    refine ⟨mem_index U x.val ?_, rfl⟩
    obtain ⟨i, hx⟩ := mem_iUnion.mp (show x ∈ ⋃ i, V i from hc.symm ▸ mem_univ x)
    exact ⟨i, show x ∈ Subtype.val ⁻¹' U i from (he i).symm ▸ hx⟩
  refine ⟨ι, T, ht, eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨_, hm x⟩, ?_, ?_⟩
  · intro x
    refine ⟨_, (ht _).mem_nhds (hm x), (finite_singleton (index U x.val)).subset ?_⟩
    rintro i ⟨y, hy, hy'⟩
    exact hy.2.symm.trans hy'.2
  intro i
  exact ⟨i, by rw [← he i]; exact fun _ h ↦ h.1⟩

/-- The full tree is paracompact. -/
instance paracompact : ParacompactSpace (Space A) :=
  (Homeomorph.Set.univ (Space A)).paracompactSpace_iff.mp (hereditarilyParacompact.out univ)

/-- The tree admits open point-star refinements. -/
instance fullyT4 : FullyT4Space (Space A) :=
  fullyT4Space_of_normalSpace_of_paracompactSpace

/-- The tree is normal and all its subsets are countable intersections of open sets. -/
instance perfectlyNormal : PerfectlyNormalSpace (Space A) where
  closed_gdelta := fun {_} _ ↦ isGdelta _

/-- A base must separate the nodes of the first row, which form a closed discrete set
indexed by the alphabet, so it has at least `#A` members. -/
theorem mk_le_of_isTopologicalBasis {B : Set (Set (Space A))}
    (hb : TopologicalSpace.IsTopologicalBasis B) : #A ≤ #B := by
  let f : A → Space A := fun a ↦ [(a, a, 0)]
  let S := Set.range f
  have hrow : ∀ x ∈ S, row x ≤ 1 := by rintro _ ⟨a, rfl⟩; exact le_rfl
  have choose_basic (a : A) : ∃ V ∈ B, f a ∈ V ∧ V ⊆ (S \ {f a})ᶜ :=
    hb.exists_subset_of_mem_open (by simp)
      (isClosed_of_bounded 1 (S := S \ {f a}) fun x hx ↦ hrow x hx.1).isOpen_compl
  choose V hv hm hsub using choose_basic
  have hi : Function.Injective (fun a ↦ (⟨V a, hv a⟩ : B)) := by
    intro a b e
    have e' : V a = V b := congrArg Subtype.val e
    have eq : f a = f b := by
      by_contra ne
      exact hsub b (e' ▸ hm a) ⟨Set.mem_range_self _, ne⟩
    exact congrArg (fun x : Letter A ↦ x.1) (List.cons.inj eq).1
  exact mk_le_of_injective hi

/-- The weight is more than the continuum when the alphabet is. -/
theorem not_weightAtMostContinuum (h : 𝔠 < #A) : ¬WeightAtMostContinuum (Space A) :=
  fun hw ↦ by
    obtain ⟨B, hb, hc⟩ := hw.out
    exact ((mk_le_of_isTopologicalBasis hb).trans hc).not_gt h

/-- The tree over the reals has cardinality continuum. -/
theorem real_cardinality : #(Space ℝ) = 𝔠 :=
  (cardinality ℝ).trans mk_real

/-- The tree over `ℝ × 𝒫(ℝ)` has cardinality `2 ^ 𝔠`. -/
theorem realPowerset_cardinality : #(Space (ℝ × Set ℝ)) = 2 ^ 𝔠 := by
  rw [cardinality, mk_prod, mk_set, mk_real, lift_id, lift_id]
  exact mul_eq_right (aleph0_lt_continuum.le.trans (cantor _).le)
    (cantor _).le (aleph0_pos.trans aleph0_lt_continuum).ne'

/-- The tree over `ℝ × 𝒫(ℝ)` has weight more than the continuum. -/
theorem realPowerset_not_weightAtMostContinuum :
    ¬WeightAtMostContinuum (Space (ℝ × Set ℝ)) := by
  apply not_weightAtMostContinuum
  rw [mk_prod, mk_set, mk_real, lift_id, lift_id, mul_eq_right
    (aleph0_lt_continuum.le.trans (cantor _).le) (cantor _).le
    (aleph0_pos.trans aleph0_lt_continuum).ne']
  exact cantor _

/-- The tree over `ℝ × 𝒫(𝒫(ℝ))` has more than `2 ^ 𝔠` nodes. -/
theorem realDoublePowerset_not_cardinality_le :
    ¬#(Space (ℝ × Set (Set ℝ))) ≤ 2 ^ 𝔠 := by
  rw [cardinality]
  have h : #(Set (Set ℝ)) ≤ #(ℝ × Set (Set ℝ)) :=
    mk_le_of_injective (f := fun x ↦ ((0 : ℝ), x)) (fun _ _ e ↦ congrArg Prod.snd e)
  rw [mk_set, mk_set, mk_real] at h
  exact ((cantor _).trans_le h).not_ge

end TopologyByExample.LargeRigidTree
