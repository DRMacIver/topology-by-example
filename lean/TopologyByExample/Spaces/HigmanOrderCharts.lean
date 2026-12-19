/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.Pi1CertificatesPart01
public import TopologyByExample.Theorems.PromotedAsphericalUnionVanKampen
import Mathlib.Tactic.TypeStar

/-!
# Coverings, order embeddings and edge labellings

A monotone map that induces isomorphisms on the principal upper sets and
bijections on the principal lower sets is a covering map for the upper-set
topologies. We give a finite test for this condition and checks for maps
and edge labellings specified by tables. The remaining results relate the
values of those labellings to generators of edge-path presentations.

The proofs are adapted from `FiniteT0FullAsphericalCertCovering`,
`AsphericalUnionCode` and `AsphericalUnionCodeTables`, written by Claude
(Anthropic's AI model) working under the direction of David R. MacIver.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.FinitePoset

universe u v

section Order

variable {α : Type u} {β : Type v} [PartialOrder α] [PartialOrder β]

/-- The order-theoretic covering condition: `p` is monotone, maps each principal upper set
`Ici a` bijectively onto `Ici (p a)` reflecting the order, and maps each principal lower set
`Iic a` bijectively onto `Iic (p a)`. -/
def IsOrderCovering (p : α → β) : Prop :=
  (∀ a b, a ≤ b → p a ≤ p b) ∧
    (∀ a x y, a ≤ x → a ≤ y → p x ≤ p y → x ≤ y) ∧
    (∀ a c, p a ≤ c → ∃ x, a ≤ x ∧ p x = c) ∧
    (∀ a x y, x ≤ a → y ≤ a → p x = p y → x = y) ∧
    (∀ a c, c ≤ p a → ∃ x, x ≤ a ∧ p x = c)

instance [Fintype α] [Fintype β] [DecidableEq α] [DecidableEq β] [DecidableLE α]
    [DecidableLE β] (p : α → β) : Decidable (IsOrderCovering p) := by
  unfold IsOrderCovering
  infer_instance

namespace IsOrderCovering

variable {p : α → β} (hp : IsOrderCovering p)
include hp

theorem monotone : Monotone p := fun a b ↦ hp.1 a b

theorem injOn_Ici (a : α) : InjOn p (Ici a) := fun x hx y hy hxy ↦
  le_antisymm (hp.2.1 a x y hx hy hxy.le) (hp.2.1 a y x hy hx hxy.ge)

theorem surjOn_Ici (a : α) : SurjOn p (Ici a) (Ici (p a)) := fun c hc ↦ hp.2.2.1 a c hc

theorem eq_of_le_of_le (z : α) {x y : α} (hx : x ≤ z) (hy : y ≤ z) (hxy : p x = p y) : x = y :=
  hp.2.2.2.1 z x y hx hy hxy

theorem exists_le_of_le (a : α) {c : β} (hc : c ≤ p a) : ∃ x, x ≤ a ∧ p x = c :=
  hp.2.2.2.2 a c hc

theorem eq_of_le_of_fiber {x y : α} (hxy : x ≤ y) (h : p x = p y) : x = y :=
  hp.eq_of_le_of_le y hxy le_rfl h

end IsOrderCovering

end Order

section Topology

private theorem isOpen_Ici {γ : Type*} [PartialOrder γ] [TopologicalSpace γ]
    [Topology.IsUpperSet γ] (a : γ) : IsOpen (Ici a) :=
  Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici a)

variable {α : Type u} {β : Type v} [PartialOrder α] [PartialOrder β] [TopologicalSpace α]
  [TopologicalSpace β] [Topology.IsUpperSet α] [Topology.IsUpperSet β]

namespace IsOrderCovering

variable {p : α → β} (hp : IsOrderCovering p)
include hp

omit [TopologicalSpace β] [Topology.IsUpperSet β] in
theorem discreteTopology_fiber (b : β) : DiscreteTopology (p ⁻¹' {b}) := by
  refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
  have : ({x} : Set (p ⁻¹' {b})) = Subtype.val ⁻¹' Ici x.val := by
    ext y
    simp only [mem_singleton_iff, mem_preimage, mem_Ici]
    refine ⟨fun h ↦ h ▸ le_rfl, fun h ↦ Subtype.ext ?_⟩
    exact (hp.eq_of_le_of_fiber h (x.property.trans y.property.symm)).symm
  rw [this]
  exact (isOpen_Ici _).preimage continuous_subtypeVal

/-- A map of posets satisfying the order covering condition is a covering map for the
upper-set topologies. -/
theorem isCoveringMap : IsCoveringMap p := by
  intro b
  have := hp.discreteTopology_fiber b
  cases isEmpty_or_nonempty (p ⁻¹' {b}) with
  | inl hempty =>
    refine IsEvenlyCovered.of_preimage_eq_empty _ ((isOpen_Ici b).mem_nhds le_rfl) ?_
    refine eq_empty_of_forall_notMem fun c hc ↦ ?_
    obtain ⟨x, -, hx⟩ := hp.exists_le_of_le c hc
    exact hempty.false ⟨x, hx⟩
  | inr hne =>
    obtain ⟨i₀⟩ := id hne
    have : Nonempty (β → α) := ⟨fun _ ↦ i₀.val⟩
    refine IsEvenlyCovered.of_trivialization (t := (isOpen_Ici b).trivializationDiscrete
      (fun i : p ⁻¹' {b} ↦ Ici i.val) (Ici b) ?_ ?_ ?_ ?_ ?_) (show b ∈ Ici b from le_rfl)
    · intro i W hW
      have hi : p i.val = b := i.property
      rw [Topology.IsUpperSet.isOpen_iff_isUpperSet, Topology.IsUpperSet.isOpen_iff_isUpperSet]
      constructor
      · rintro hWu x y hxy ⟨hx, hix⟩
        exact ⟨hWu (hp.monotone hxy) hx, hix.trans hxy⟩
      · intro h c c' hcc' hc
        have hbc : p i.val ≤ c := by rw [hi]; exact hW hc
        obtain ⟨x, hix, rfl⟩ := hp.surjOn_Ici i.val hbc
        obtain ⟨y, hiy, rfl⟩ := hp.surjOn_Ici i.val (hbc.trans hcc')
        exact (h (hp.2.1 i.val x y hix hiy hcc') ⟨hc, hix⟩).1
    · exact fun i ↦ hp.injOn_Ici i.val
    · intro i
      have hi : p i.val = b := i.property
      simpa only [hi] using hp.surjOn_Ici i.val
    · intro i j hij
      refine Set.disjoint_left.mpr fun z hi hj ↦ hij (Subtype.ext ?_)
      exact hp.eq_of_le_of_le z hi hj (i.property.trans j.property.symm)
    · intro c hc
      obtain ⟨x, hxc, hx⟩ := hp.exists_le_of_le c hc
      exact mem_iUnion.mpr ⟨⟨x, hx⟩, hxc⟩

end IsOrderCovering

end Topology

end TopologyByExample.FinitePoset

/-! ### Edge labellings and finite cocycle checks -/

namespace TopologyByExample.AsphericalUnion

open FinitePoset FinitePoset.EdgePath

variable {G : Type*} [Group G]

/-- The edge labelling of a code given by a function on pairs of labels. -/
def codeLabel (c : Code) (lab : ℕ → ℕ → G) : Edge c.Space → G :=
  fun e ↦ lab e.val.1.val e.val.2.val

/-- A labelling read from packed tables: the value of `(x, y)` is the entry of `vals` whose
index is the field of `w` bits of the `x`th table at position `y`. -/
def packedLabel (vals : List G) (tabs : List ℕ) (w : ℕ) (x y : ℕ) : G :=
  vals.getD ((tabs.getD x 0 >>> (w * y)) % 2 ^ w) 1

variable [DecidableEq G]

/-- The cocycle condition of `codeLabel c lab` on every chain of three points, as a
computation. -/
def cocycleCheck (c : Code) (lab : ℕ → ℕ → G) : Bool :=
  (List.range c.n).all fun z ↦ (List.range c.n).all fun y ↦
    !bit (c.row z) y || Nat.beq y z || (List.range c.n).all fun x ↦
      !bit (c.row y) x || Nat.beq x y || decide (lab x y * lab y z = lab x z)

/-- **Soundness of the cocycle check.** -/
theorem isCocycle_of_cocycleCheck {c : Code} {lab : ℕ → ℕ → G}
    (h : cocycleCheck c lab = true) : IsCocycle (codeLabel c lab) := by
  intro a b d hab hbd
  simp only [cocycleCheck, List.all_eq_true, List.mem_range, Bool.or_eq_true, bit_eq_testBit,
    Bool.not_eq_eq_eq_not, Bool.not_true, Nat.beq_eq, decide_eq_true_eq] at h
  have hne : ∀ {x y : c.Space}, x < y → x.val ≠ y.val := fun hxy he ↦
    hxy.ne (Code.Space.ext he)
  rcases h d.val d.lt b.val b.lt with (h1 | h1) | h1
  · exact absurd hbd.le (by rw [Code.le_iff_testBit, h1]; decide)
  · exact absurd h1 (hne hbd)
  rcases h1 a.val a.lt with (h2 | h2) | h2
  · exact absurd hab.le (by rw [Code.le_iff_testBit, h2]; decide)
  · exact absurd h2 (hne hab)
  · exact h2

end TopologyByExample.AsphericalUnion

open CategoryTheory Set Topology Function

namespace TopologyByExample.AsphericalUnion

open FinitePoset FinitePoset.EdgePath FinitePoset.Pi1Cert GroupCert

/-! ### Order embeddings -/

section Tables

variable {k c : Code} {f inv : List ℕ}

/-- The table `f` (labels of `c`, one for each point of `k`) preserves and reflects the order. -/
def mapCheck (k c : Code) (f : List ℕ) : Bool :=
  (List.range k.n).all fun a ↦ Nat.blt (f.getD a 0) c.n &&
    (List.range k.n).all fun b ↦ bit (c.row (f.getD b 0)) (f.getD a 0) == bit (k.row b) a

theorem mapCheck_lt (h : mapCheck k c f = true) (a : k.Space) : f.getD a.val 0 < c.n := by
  simp only [mapCheck, List.all_eq_true, List.mem_range, Bool.and_eq_true, Nat.blt_eq] at h
  exact (h a.val a.lt).1

theorem mapCheck_testBit (h : mapCheck k c f = true) (a b : k.Space) :
    (c.row (f.getD b.val 0)).testBit (f.getD a.val 0) = (k.row b.val).testBit a.val := by
  simp only [mapCheck, List.all_eq_true, List.mem_range, Bool.and_eq_true, beq_iff_eq,
    bit_eq_testBit] at h
  exact (h a.val a.lt).2 b.val b.lt

/-- The order embedding given by a checked table. -/
def tableEmb (h : mapCheck k c f = true) : k.Space ↪o c.Space :=
  OrderEmbedding.ofMapLEIff (fun a ↦ ⟨f.getD a.val 0, mapCheck_lt h a⟩) fun a b ↦ by
    change (c.row (f.getD b.val 0)).testBit (f.getD a.val 0) = true ↔
      (k.row b.val).testBit a.val = true
    rw [mapCheck_testBit h]

@[simp]
theorem tableEmb_val (h : mapCheck k c f = true) (a : k.Space) :
    (tableEmb h a).val = f.getD a.val 0 :=
  rfl

/-- The image of a table is the mask `m`, with `inv` a right inverse on it. -/
def imageCheck (k c : Code) (f inv : List ℕ) (m : ℕ) : Bool :=
  ((List.range k.n).all fun a ↦ bit m (f.getD a 0)) &&
    (List.range c.n).all fun y ↦ !bit m y ||
      (Nat.blt (inv.getD y 0) k.n && Nat.beq (f.getD (inv.getD y 0) 0) y)

theorem mem_range_tableEmb (h : mapCheck k c f = true) {m : ℕ}
    (hm : imageCheck k c f inv m = true) (y : c.Space) :
    y ∈ range (tableEmb h) ↔ m.testBit y.val = true := by
  simp only [imageCheck, List.all_eq_true, List.mem_range, Bool.and_eq_true, Bool.or_eq_true,
    Bool.not_eq_eq_eq_not, Bool.not_true, Nat.blt_eq, Nat.beq_eq, bit_eq_testBit] at hm
  constructor
  · rintro ⟨a, rfl⟩
    exact hm.1 a.val a.lt
  · intro hy
    rcases hm.2 y.val y.lt with h' | ⟨hlt, heq⟩
    · rw [hy] at h'
      exact absurd h' (by decide)
    · exact ⟨⟨_, hlt⟩, Code.Space.ext heq⟩

/-- `f` and `inv` are inverse tables between the points of `k` and of `c`, and `f` reverses the
order. -/
def antiCheck (k c : Code) (f inv : List ℕ) : Bool :=
  ((List.range k.n).all fun a ↦ Nat.blt (f.getD a 0) c.n &&
    Nat.beq (inv.getD (f.getD a 0) 0) a) &&
  ((List.range c.n).all fun y ↦ Nat.blt (inv.getD y 0) k.n &&
    Nat.beq (f.getD (inv.getD y 0) 0) y) &&
  (List.range k.n).all fun a ↦ (List.range k.n).all fun b ↦
    bit (c.row (f.getD b 0)) (f.getD a 0) == bit (k.row a) b

theorem antiCheck_spec (h : antiCheck k c f inv = true) :
    (∀ a : k.Space, f.getD a.val 0 < c.n ∧ inv.getD (f.getD a.val 0) 0 = a.val) ∧
    (∀ y : c.Space, inv.getD y.val 0 < k.n ∧ f.getD (inv.getD y.val 0) 0 = y.val) ∧
    ∀ a b : k.Space,
      (c.row (f.getD b.val 0)).testBit (f.getD a.val 0) = (k.row a.val).testBit b.val := by
  simp only [antiCheck, List.all_eq_true, List.mem_range, Bool.and_eq_true, Nat.blt_eq,
    Nat.beq_eq, beq_iff_eq, bit_eq_testBit] at h
  exact ⟨fun a ↦ h.1.1 a.val a.lt, fun y ↦ h.1.2 y.val y.lt, fun a b ↦ h.2 a.val a.lt b.val b.lt⟩

/-- The anti-isomorphism given by checked tables. -/
def antiEquiv (h : antiCheck k c f inv = true) : k.Space ≃ c.Space where
  toFun a := ⟨f.getD a.val 0, ((antiCheck_spec h).1 a).1⟩
  invFun y := ⟨inv.getD y.val 0, ((antiCheck_spec h).2.1 y).1⟩
  left_inv a := Code.Space.ext ((antiCheck_spec h).1 a).2
  right_inv y := Code.Space.ext ((antiCheck_spec h).2.1 y).2

theorem antiEquiv_le_iff (h : antiCheck k c f inv = true) (a b : k.Space) :
    antiEquiv h a ≤ antiEquiv h b ↔ b ≤ a := by
  change (c.row (f.getD b.val 0)).testBit (f.getD a.val 0) = true ↔
    (k.row a.val).testBit b.val = true
  rw [(antiCheck_spec h).2.2]

end Tables

/-! ### Packed labellings -/

section Labels

/-- The value code of the pair `(x, y)` in packed tables of fields of `w` bits. -/
def packedCode (tabs : List ℕ) (w x y : ℕ) : ℕ := (tabs.getD x 0 >>> (w * y)) % 2 ^ w

theorem packedLabel_eq {G : Type*} [Group G] (vals : List G) (tabs : List ℕ) (w x y : ℕ) :
    packedLabel vals tabs w x y = vals.getD (packedCode tabs w x y) 1 :=
  rfl

/-- Every strictly comparable pair `a < b` of `k` has codes related by `rel`: the code of its
image under the table `f` in the tables `tc`, and its code in the tables `tk`. -/
def relCheck (k : Code) (f : List ℕ) (tk : List ℕ) (wk : ℕ) (tc : List ℕ) (wc : ℕ)
    (rel : ℕ → ℕ → Bool) : Bool :=
  (List.range k.n).all fun b ↦ (List.range k.n).all fun a ↦
    !bit (k.row b) a || Nat.beq a b ||
      rel (packedCode tc wc (f.getD a 0) (f.getD b 0)) (packedCode tk wk a b)

variable {k c : Code} {f : List ℕ} {K G : Type*} [Group K] [Group G]

theorem pullLabel_tableEmb_eq (hf : mapCheck k c f = true) {tk tc : List ℕ} {wk wc : ℕ}
    {rel : ℕ → ℕ → Bool} (h : relCheck k f tk wk tc wc rel = true) {vk : List K} {vc : List G}
    (φ : K →* G) (hrel : ∀ i j, rel i j = true → vc.getD i 1 = φ (vk.getD j 1)) :
    pullLabel (tableEmb hf) (codeLabel c (packedLabel vc tc wc)) =
      mapLabel φ (codeLabel k (packedLabel vk tk wk)) := by
  funext e
  obtain ⟨⟨a, b⟩, hab⟩ := e
  simp only [pullLabel, mapLabel, codeLabel, packedLabel_eq, tableEmb_val]
  apply hrel
  simp only [relCheck, List.all_eq_true, List.mem_range, Bool.or_eq_true, Bool.not_eq_eq_eq_not,
    Bool.not_true, Nat.beq_eq, bit_eq_testBit] at h
  rcases h b.val b.lt a.val a.lt with (h1 | h1) | h1
  · exact absurd (Code.le_iff_testBit.mp hab.le) (by rw [h1]; decide)
  · exact absurd (Code.Space.ext h1) hab.ne
  · exact h1

/-- A packed labelling has a code in `zs` on the edges of a tree datum. -/
def treeCheck (c : Code) (t : TreeData) (tabs : List ℕ) (w : ℕ) (zs : List ℕ) : Bool :=
  (List.range c.n).all fun v ↦ Nat.beq v t.root ||
    zs.any (Nat.beq · (bif ltb c (t.par v) v then packedCode tabs w (t.par v) v
      else packedCode tabs w v (t.par v)))

theorem label_tree_edge {t : TreeData} (ht : t.check c = true) {tabs : List ℕ} {w : ℕ}
    {zs : List ℕ} (h : treeCheck c t tabs w zs = true) {vals : List G}
    (h1 : ∀ z ∈ zs, vals.getD z 1 = 1)
    (v : c.Space) (hv : v ≠ TreeData.rootPoint ht) :
    codeLabel c (packedLabel vals tabs w) ((TreeData.tree ht).edge v hv) = 1 := by
  have hv' : v.val ≠ t.root := fun e ↦ hv (Code.Space.ext e)
  simp only [treeCheck, List.all_eq_true, List.mem_range, Bool.or_eq_true, Nat.beq_eq,
    List.any_eq_true] at h
  obtain ⟨z, hz, hc⟩ := (h v.val v.lt).resolve_left hv'
  have hp := TreeData.parentPoint_val ht v hv
  unfold RootedTree.edge
  split_ifs with hlt
  · have hb : ltb c (t.par v.val) v.val = true := by
      rw [← hp]
      exact lt_iff_ltb.mp hlt
    simp only [hb, Bool.cond_true] at hc
    change vals.getD (packedCode tabs w ((TreeData.tree ht).parent v).val v.val) 1 = 1
    change vals.getD (packedCode tabs w (TreeData.parentPoint ht v).val v.val) 1 = 1
    rw [hp, ← hc, h1 z hz]
  · have hb : ltb c (t.par v.val) v.val = false := by
      rw [← hp, Bool.eq_false_iff]
      exact fun e ↦ hlt (lt_iff_ltb.mpr e)
    simp only [hb, Bool.cond_false] at hc
    change vals.getD (packedCode tabs w v.val (TreeData.parentPoint ht v).val) 1 = 1
    rw [hp, ← hc, h1 z hz]

end Labels

/-! ### Holonomy of the generators of the edge-path presentation -/

section Generators

variable {c : Code} {t : TreeData} (ht : t.check c = true)

theorem edgePathMulEquiv_symm_elem {i : ℕ} (hi : i < (edgeList c).length) :
    (edgePathMulEquiv t ht).symm ((edgePres c t).elem [2 * i]) =
      EdgePath.gen (TreeData.tree ht) (edgeEquiv.symm ⟨i, hi⟩) := by
  apply (edgePathMulEquiv t ht).injective
  rw [MulEquiv.apply_symm_apply]
  have e2 : ∀ e, edgePathMulEquiv t ht (EdgePath.gen (TreeData.tree ht) e) =
      PresentedGroup.of (rels := (edgePres c t).relSet) (edgeEquiv e) := fun _ ↦ rfl
  rw [e2, Equiv.apply_symm_apply]
  change PresentedGroup.mk _ (evalWord (edgeList c).length [2 * i]) = _
  rw [evalWord_gen hi]
  rfl

variable {G : Type*} [Group G] {L : Edge c.Space → G} (hL : IsCocycle L)
  (hT : ∀ v (hv : v ≠ TreeData.rootPoint ht), L ((TreeData.tree ht).edge v hv) = 1)

include hT in
theorem loopHom_symm_elem_even {i : ℕ} (hi : i < (edgeList c).length) :
    loopHom (holonomy hL) (TreeData.rootPoint ht)
        ((Pi1Cert.fundamentalGroupMulEquiv t ht).symm ((edgePres c t).elem [2 * i])) =
      L (edgeEquiv.symm ⟨i, hi⟩) := by
  change loopHom _ _ ((EdgePath.fundamentalGroupMulEquiv (TreeData.tree ht)).symm
    ((edgePathMulEquiv t ht).symm ((edgePres c t).elem [2 * i]))) = _
  rw [edgePathMulEquiv_symm_elem ht hi, EdgePath.fundamentalGroupMulEquiv_symm_gen]
  exact loopHom_holonomy_edgeLoop _ hL hT _

include hT in
theorem loopHom_symm_elem_odd {i : ℕ} (hi : i < (edgeList c).length) :
    loopHom (holonomy hL) (TreeData.rootPoint ht)
        ((Pi1Cert.fundamentalGroupMulEquiv t ht).symm ((edgePres c t).elem [2 * i + 1])) =
      (L (edgeEquiv.symm ⟨i, hi⟩))⁻¹ := by
  rw [← loopHom_symm_elem_even ht hL hT hi, ← map_inv, ← map_inv]
  congr 2
  exact (Pres.elem_gen_inv _ hi).trans (by rw [Pres.elem_gen _ hi])

omit [Group G] in
theorem codeLabel_edgeEquiv_symm (lab : ℕ → ℕ → G) {i : ℕ} (hi : i < (edgeList c).length) :
    codeLabel c lab (edgeEquiv.symm ⟨i, hi⟩) = lab (edgeList c)[i].1 (edgeList c)[i].2 :=
  rfl

omit [Group G] in
theorem codeLabel_edgeEquiv_symm_of_eq (lab : ℕ → ℕ → G) {pairs : List (ℕ × ℕ)}
    (hp : edgeList c = pairs) {i : ℕ} (hi : i < (edgeList c).length) :
    codeLabel c lab (edgeEquiv.symm ⟨i, hi⟩) =
      lab (pairs.getD i (0, 0)).1 (pairs.getD i (0, 0)).2 := by
  rw [codeLabel_edgeEquiv_symm]
  have : (edgeList c)[i] = pairs.getD i (0, 0) := by
    rw [List.getD_eq_getElem?_getD, ← hp, List.getElem?_eq_getElem hi, Option.getD_some]
  rw [this]

end Generators

/-! ### Miscellany -/

theorem isCocycle_of_mapLabel {P : Type*} [PartialOrder P] {G K : Type*} [Group G] [Group K]
    {L : Edge P → G} (f : G →* K) (hf : Injective f) (h : IsCocycle (mapLabel f L)) :
    IsCocycle L := fun a b d hab hbd ↦ hf (by rw [map_mul]; exact h a b d hab hbd)

theorem bijective_of_comp_eq_id {A B : Type*} [Monoid A] [Monoid B] (f : A →* B) (g : B →* A)
    (h₁ : f.comp g = MonoidHom.id B) (h₂ : g.comp f = MonoidHom.id A) : Bijective f :=
  (MonoidHom.toMulEquiv f g h₂ h₁).bijective

/-! ### Tietze isomorphisms on generators -/

theorem Tietze.mulEquiv_symm_elem {P Q : Pres} {DP DQ : Derivation} {T : Tietze}
    (hP : DP.check P = true) (hQ : DQ.check Q = true) (h : T.check P Q DP DQ = true)
    {i : ℕ} (hi : i < T.bwd.length) :
    (Tietze.mulEquiv hP hQ h).symm (Q.elem [2 * i]) = P.elem (T.bwd.getD i []) := by
  change homOfImgs Q P T.bwd (relsCheck_spec hP (Tietze.check_parts h).2.1).1
    (relsCheck_spec hP (Tietze.check_parts h).2.1).2 (Q.elem [2 * i]) = _
  rw [homOfImgs_elem]
  congr 1
  simp only [subst]
  simp [hi]

theorem Pres.congrMulEquiv_symm_elem {P Q : Pres} (h : P = Q) (w : List ℕ) :
    (Pres.congrMulEquiv h).symm (Q.elem w) = P.elem w := by
  subst h
  rfl

end TopologyByExample.AsphericalUnion
