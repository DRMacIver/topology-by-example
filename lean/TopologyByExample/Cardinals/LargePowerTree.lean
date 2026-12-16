/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.BranchCubeRank
public import TopologyByExample.Cardinals.ForcingBaseTwin006
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A first-countable Hausdorff space with more than continuum many isolated points

Take the first full binary tree with more than continuum many branches.
Isolate its branches and adjoin all countably generated nodes. Basic neighbourhoods
of a node include branches tracing a given prefix of the node but exclude all
branches passing through the node. This exclusion separates comparable nodes.

Every infinite set of isolated branches accumulates at a node, so covering the
nodes leaves only finitely many points uncovered. The nodes form a closed discrete
set of cardinality continuum. This gives Lindelöf degree exactly continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.Cardinals.NodeTree

/-- Coordinates of the first binary tree with more than continuum many branches. -/
abbrev Coord := (BranchCube.height 𝔠).ord.ToType

theorem mk_coord : #Coord = BranchCube.height 𝔠 := mk_ord_toType _

instance : Infinite Coord :=
  aleph0_le_mk_iff.mp (mk_coord.symm ▸ BranchCube.aleph0_le_height aleph0_lt_continuum.le)

theorem continuum_lt_branches : 𝔠 < #(Coord → Bool) := by
  simp only [mk_arrow, mk_bool, lift_id, mk_coord]
  exact BranchCube.lt_power_height _

private abbrev Prefix := Σ i : Coord, Iic i → Bool

private theorem mk_prefix_le : #Prefix ≤ 𝔠 := by
  have hi : #Coord ≤ 𝔠 := mk_coord.le.trans (BranchCube.height_le _)
  have h (i : Coord) : #(Iic i → Bool) ≤ 𝔠 := by
    have hlt := Cardinal.mk_Iic_lt i (by rw [mk_coord, Ordinal.type_toType])
      (aleph0_le_mk Coord)
    rw [mk_coord] at hlt
    simp only [mk_arrow, mk_bool, lift_id]
    by_contra! he
    exact hlt.not_ge (csInf_le' (show #(Iic i) ∈ {μ : Cardinal.{0} | 𝔠 < 2 ^ μ} from he))
  rw [Prefix, mk_sigma]
  exact (sum_le_mk_mul_iSup _).trans
    ((mul_le_mul' hi (ciSup_le' h)).trans_eq continuum_mul_self)

/-- Recording a sequence of prefixes suffices to determine the entire node. -/
private theorem mk_node_le : #(Node Coord) ≤ 𝔠 := by
  let code (p : Node Coord) (n : ℕ) : Prefix := ⟨p.cut n, fun i ↦ p.bits i.val⟩
  have hinj : Function.Injective code := by
    intro p q he
    have hc (n : ℕ) : p.cut n = q.cut n := congrArg Sigma.fst (congrFun he n)
    have hd : p.dom = q.dom := by
      ext i
      simp only [p.mem_iff, q.mem_iff, hc]
    refine Node.ext hd (funext fun i ↦ ?_)
    by_cases hi : i ∈ p.dom
    · obtain ⟨n, hn⟩ := (p.mem_iff _).mp hi
      have hq : i ≤ q.cut n := hc n ▸ hn
      let bit (z : Prefix) := if h : i ≤ z.1 then z.2 ⟨i, h⟩ else false
      simpa only [bit, code, hn, hq, ↓reduceDIte] using congrArg bit (congrFun he n)
    · rw [p.pad i hi, q.pad i (hd ▸ hi)]
  refine (mk_le_of_injective hinj).trans ?_
  rw [mk_arrow, mk_nat, lift_id, lift_id]
  exact (power_le_power_right mk_prefix_le).trans_eq continuum_power_aleph0

/-- A fixed countable sequence of distinct coordinates already admits continuum
many assignments of bits. -/
theorem mk_node : #(Node Coord) = 𝔠 := by
  classical
  let s := Infinite.natEmbedding Coord
  let R := {i : Coord | ∃ n, i ≤ s n}
  let p (f : ℕ → Bool) : Node Coord :=
    ⟨R, Function.extend s f (fun _ ↦ false), ⟨s, fun _ ↦ Iff.rfl⟩, by
      intro i hi
      apply Function.extend_apply'
      rintro ⟨n, rfl⟩
      exact hi ⟨n, le_rfl⟩⟩
  have hp : Function.Injective p := by
    intro f g he
    funext n
    simpa only [p, s.injective.extend_apply] using
      congrArg (fun t : Node Coord ↦ t.bits (s n)) he
  have hm : #(ℕ → Bool) = 𝔠 := by simp [mk_pi, two_power_aleph0]
  exact le_antisymm mk_node_le (hm.ge.trans (mk_le_of_injective hp))

/-- Nodes and isolated branches of the binary tree. -/
structure Point where
  /-- Either a node or a full branch. -/
  val : Node Coord ⊕ (Coord → Bool)

/-- Include a node in the disjoint union. -/
abbrev node (p : Node Coord) : Point := ⟨.inl p⟩

/-- Include a full branch as an isolated point. -/
abbrev branch (b : Coord → Bool) : Point := ⟨.inr b⟩

/-- A neighbourhood of a node contains nearby branches but omits all extensions. -/
def basic (p : Node Coord) (i : Coord) : Set Point :=
  {x | x = node p ∨ ∃ b, x = branch b ∧ Near p i b}

private theorem basic_mono (p : Node Coord) {i j : Coord} (h : i ≤ j) :
    basic p j ⊆ basic p i := by
  rintro x (h | ⟨b, rfl, hb⟩)
  · exact Or.inl h
  · exact Or.inr ⟨b, rfl, hb.mono h⟩

instance : TopologicalSpace Point where
  IsOpen U := ∀ p, node p ∈ U → ∃ i ∈ p.dom, basic p i ⊆ U
  isOpen_univ p _ := ⟨_, p.cut_mem 0, subset_univ _⟩
  isOpen_inter _ _ ha hb p hp := by
    obtain ⟨i, hi, hs⟩ := ha p hp.1
    obtain ⟨j, hj, ht⟩ := hb p hp.2
    rcases le_total i j with h | h
    · exact ⟨j, hj, subset_inter ((basic_mono p h).trans hs) ht⟩
    · exact ⟨i, hi, subset_inter hs ((basic_mono p h).trans ht)⟩
  isOpen_sUnion S hS p hp := by
    obtain ⟨U, hU, hpU⟩ := mem_sUnion.mp hp
    obtain ⟨i, hi, hs⟩ := hS U hU p hpU
    exact ⟨i, hi, hs.trans (subset_sUnion_of_mem hU)⟩

theorem isOpen_iff {U : Set Point} :
    IsOpen U ↔ ∀ p, node p ∈ U → ∃ i ∈ p.dom, basic p i ⊆ U := Iff.rfl

@[simp]
theorem node_mem_basic {p q : Node Coord} {i : Coord} : node q ∈ basic p i ↔ q = p := by
  simp [basic, node, branch]

@[simp]
theorem branch_mem_basic {p : Node Coord} {i : Coord} {b : Coord → Bool} :
    branch b ∈ basic p i ↔ Near p i b := by
  simp [basic, node, branch]

theorem isOpen_basic {p : Node Coord} {i : Coord} (hi : i ∈ p.dom) : IsOpen (basic p i) := by
  apply isOpen_iff.mpr
  intro q hq
  obtain rfl := node_mem_basic.mp hq
  exact ⟨i, hi, Subset.rfl⟩

theorem isOpen_branch (b : Coord → Bool) : IsOpen ({branch b} : Set Point) :=
  isOpen_iff.mpr fun p hp ↦ by simp [node, branch] at hp

/-- A branch either extends the node, so is always excluded, or fails at some cutoff. -/
private theorem separates_branch (p : Node Coord) (b : Coord → Bool) :
    ∃ i ∈ p.dom, Disjoint (basic p i) {branch b} := by
  by_cases h : ∃ j ∈ p.dom, b j ≠ p.bits j
  · obtain ⟨i, hi, hne⟩ := h
    refine ⟨i, hi, disjoint_left.mpr ?_⟩
    rintro _ hx (rfl : _ = branch b)
    exact hne ((branch_mem_basic.mp hx).1 i le_rfl)
  · refine ⟨_, p.cut_mem 0, disjoint_left.mpr ?_⟩
    rintro _ hx (rfl : _ = branch b)
    exact h (branch_mem_basic.mp hx).2

/-- If every pair of cutoffs has a common approximating branch, the nodes agree
on their common domain and neither domain can properly contain the other. -/
private theorem separates_nodes (p q : Node Coord) (hne : p ≠ q) :
    ∃ i ∈ p.dom, ∃ j ∈ q.dom, Disjoint (basic p i) (basic q j) := by
  by_contra h
  have hover (i) (hi : i ∈ p.dom) (j) (hj : j ∈ q.dom) :
      ∃ b, Near p i b ∧ Near q j b := by
    by_contra hd
    refine h ⟨i, hi, j, hj, disjoint_left.mpr ?_⟩
    rintro ⟨r | b⟩ hp hq
    · exact hne ((node_mem_basic.mp hp).symm.trans (node_mem_basic.mp hq))
    · exact hd ⟨b, branch_mem_basic.mp hp, branch_mem_basic.mp hq⟩
  have he (i) (hi : i ∈ p.dom) (hj : i ∈ q.dom) : p.bits i = q.bits i := by
    obtain ⟨b, hp, hq⟩ := hover i hi i hj
    exact (hp.1 i le_rfl).symm.trans (hq.1 i le_rfl)
  have hd : p.dom = q.dom := by
    ext i
    constructor
    · intro hi
      by_contra hn
      obtain ⟨b, hp, hq⟩ := hover i hi _ (q.cut_mem 0)
      obtain ⟨j, hj, hne'⟩ := hq.2
      have hji : j ≤ i := not_lt.mp fun hij ↦ hn (q.mem_of_le hj hij.le)
      exact hne' ((hp.1 j hji).trans (he j (p.mem_of_le hi hji) hj))
    · intro hi
      by_contra hn
      obtain ⟨b, hp, hq⟩ := hover _ (p.cut_mem 0) i hi
      obtain ⟨j, hj, hne'⟩ := hp.2
      have hji : j ≤ i := not_lt.mp fun hij ↦ hn (p.mem_of_le hj hij.le)
      exact hne' ((hq.1 j hji).trans (he j hj (q.mem_of_le hi hji)).symm)
  apply hne
  refine Node.ext hd (funext fun i ↦ ?_)
  by_cases hi : i ∈ p.dom
  · exact he i hi (hd ▸ hi)
  · rw [p.pad i hi, q.pad i (hd ▸ hi)]

instance : T2Space Point where
  t2 x y hne := by
    obtain ⟨p | b⟩ := x <;> obtain ⟨q | c⟩ := y
    · obtain ⟨i, hi, j, hj, hd⟩ := separates_nodes p q (fun he ↦ hne (congrArg node he))
      exact ⟨_, _, isOpen_basic hi, isOpen_basic hj,
        node_mem_basic.mpr rfl, node_mem_basic.mpr rfl, hd⟩
    · obtain ⟨i, hi, hd⟩ := separates_branch p c
      exact ⟨_, _, isOpen_basic hi, isOpen_branch _, node_mem_basic.mpr rfl, rfl, hd⟩
    · obtain ⟨j, hj, hd⟩ := separates_branch q b
      exact ⟨_, _, isOpen_branch _, isOpen_basic hj, rfl, node_mem_basic.mpr rfl, hd.symm⟩
    · exact ⟨_, _, isOpen_branch b, isOpen_branch c, rfl, rfl, disjoint_singleton.mpr hne⟩

/-- At each node the generating cutoffs provide a countable base. -/
theorem character_eq : character Point = ℵ₀ := by
  refine le_antisymm ((character_le_iff le_rfl).mpr ?_) (aleph0_le_character _)
  rintro ⟨p | b⟩
  · refine ⟨range (fun n ↦ basic p (p.cut n)), ?_, ?_, mk_range_le.trans_eq mk_nat⟩
    · rintro _ ⟨n, rfl⟩
      exact ⟨isOpen_basic (p.cut_mem n), node_mem_basic.mpr rfl⟩
    · intro U hu hx
      obtain ⟨i, hi, hs⟩ := isOpen_iff.mp hu p hx
      obtain ⟨n, hn⟩ := (p.mem_iff i).mp hi
      exact ⟨_, ⟨n, rfl⟩, (basic_mono p hn).trans hs⟩
  · refine ⟨{{branch b}}, ?_, fun _ _ hx ↦ ⟨_, rfl, singleton_subset_iff.mpr hx⟩, ?_⟩
    · rintro _ (rfl : _ = {branch b})
      exact ⟨isOpen_branch _, rfl⟩
    · exact (lt_aleph0_of_finite _).le

instance : Infinite Point :=
  Infinite.of_injective branch (fun _ _ he ↦ Sum.inr.inj (congrArg Point.val he))

theorem card_eq : card Point = #(Coord → Bool) := by
  let e : Point ≃ Node Coord ⊕ (Coord → Bool) :=
    ⟨Point.val, Point.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [card_eq_mk, mk_congr e, mk_sum, lift_id, lift_id, mk_node,
    Cardinal.add_eq_max aleph0_lt_continuum.le, max_eq_right continuum_lt_branches.le]

/-- All full branches are isolated. -/
theorem cellularity_eq : cellularity Point = #(Coord → Bool) := by
  refine le_antisymm ((cellularity_le_card _).trans_eq card_eq) ?_
  let f (b : Coord → Bool) : Set Point := {branch b}
  have hi : Function.Injective f := by
    intro b c h
    have he : branch b = branch c := singleton_injective h
    exact Sum.inr.inj (congrArg Point.val he)
  rw [← mk_range_eq f hi]
  apply mk_le_cellularity
  · rintro _ ⟨b, rfl⟩
    exact ⟨isOpen_branch b, singleton_nonempty _⟩
  · rintro _ ⟨b, rfl⟩ _ ⟨c, rfl⟩ hne
    exact disjoint_singleton.mpr fun he ↦ hne (congrArg singleton he)

theorem density_eq : density Point = #(Coord → Bool) :=
  le_antisymm ((density_le_card _).trans_eq card_eq)
    (cellularity_eq.ge.trans (cellularity_le_density _))

theorem weight_eq : weight Point = #(Coord → Bool) := by
  refine le_antisymm ((weight_le_max_card_character _).trans ?_)
    (density_eq.ge.trans (density_le_weight _))
  rw [card_eq, character_eq, max_eq_left (aleph0_le_mk _)]

/-- Covering the nodes leaves only finitely many isolated points. -/
private theorem lindelofDegree_le : lindelofDegree Point ≤ 𝔠 := by
  rw [lindelofDegree_le_iff aleph0_lt_continuum.le]
  intro U ho hcov
  have hp (p : Node Coord) : ∃ u ∈ U, node p ∈ u :=
    mem_sUnion.mp (hcov.symm ▸ mem_univ _)
  choose v hv hmem using hp
  let R := {b | ∀ p, branch b ∉ v p}
  have hf : R.Finite := by
    by_contra hi
    obtain ⟨p, ha⟩ := exists_accumulation_node hi
    obtain ⟨i, hi, hs⟩ := isOpen_iff.mp (ho _ (hv p)) p (hmem p)
    obtain ⟨b, hb, hb'⟩ := ha i hi
    exact hb p (hs (branch_mem_basic.mpr hb'))
  have hr (b : R) : ∃ u ∈ U, branch b.val ∈ u :=
    mem_sUnion.mp (hcov.symm ▸ mem_univ _)
  choose w hw hbw using hr
  refine ⟨range v ∪ range w, union_subset (range_subset_iff.mpr hv) (range_subset_iff.mpr hw),
    ?_, ?_⟩
  · have hs : #R ≤ 𝔠 := (le_aleph0_iff_set_countable.mpr hf.countable).trans aleph0_lt_continuum.le
    exact (mk_union_le _ _).trans
      ((add_le_add (mk_range_le.trans_eq mk_node) (mk_range_le.trans hs)).trans_eq
        (Cardinal.add_eq_self aleph0_lt_continuum.le))
  · refine eq_univ_of_forall ?_
    rintro ⟨p | b⟩
    · exact mem_sUnion.mpr ⟨_, Or.inl (mem_range_self p), hmem p⟩
    · by_cases hb : b ∈ R
      · exact mem_sUnion.mpr ⟨_, Or.inr (mem_range_self (⟨b, hb⟩ : R)), hbw _⟩
      · obtain ⟨p, hvp⟩ := not_forall.mp hb
        exact mem_sUnion.mpr ⟨_, Or.inl (mem_range_self p), not_not.mp hvp⟩

/-- An open cover whose members each cover only one node gives the reverse inequality. -/
theorem lindelofDegree_eq : lindelofDegree Point = 𝔠 := by
  refine le_antisymm lindelofDegree_le ?_
  let U (p : Node Coord) := {x : Point | ∀ q, x = node q → q = p}
  have hu (p : Node Coord) : IsOpen (U p) := by
    apply isOpen_iff.mpr
    intro q hq
    refine ⟨_, q.cut_mem 0, ?_⟩
    intro x hx r
    rintro rfl
    exact (node_mem_basic.mp hx).trans (hq q rfl)
  have hcov : (⋃ p, U p) = Set.univ := by
    have hi : Infinite (Node Coord) := aleph0_le_mk_iff.mp (mk_node.symm ▸ aleph0_lt_continuum.le)
    refine eq_univ_of_forall ?_
    rintro ⟨p | b⟩
    · exact mem_iUnion.mpr ⟨p, fun q he ↦ (Sum.inl.inj (congrArg Point.val he)).symm⟩
    · exact mem_iUnion.mpr ⟨Classical.arbitrary _, fun q he ↦ by cases he⟩
  obtain ⟨s, hs, hcover⟩ := exists_indexed_subcover_of_lindelofDegree_le le_rfl hu hcov
  have he : s = Set.univ := by
    refine eq_univ_of_forall fun p ↦ ?_
    obtain ⟨q, hq, hp⟩ := mem_iUnion₂.mp (hcover.symm ▸ mem_univ (node p))
    exact (hp _ rfl).symm ▸ hq
  simpa only [he, mk_univ, mk_node, lift_id] using hs

/-- The isolated branches outnumber the continuum, while the node space has
cardinality and Lindelöf degree exactly continuum. -/
theorem vector :
    classicSixVec Point = ![#(Coord → Bool), #(Coord → Bool), #(Coord → Bool),
      𝔠, ℵ₀, #(Coord → Bool)] := by
  ext i
  fin_cases i <;> simp [classicSixVec, cellularity_eq, density_eq, weight_eq, lindelofDegree_eq,
    character_eq, card_eq]

private def chain : ℕ → Cardinal.{0}
  | 0 => ℵ₀
  | 1 => 𝔠
  | 2 => #(Coord → Bool)
  | n + 3 => 2 ^ chain (n + 2)

/-- The first-countable profile with maximal cellularity and Lindelöf degree
continuum is realised in ZFC. -/
theorem rank_realised :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = ⟨0, 1, 2, 2, 2, 1, 0, 2⟩ := by
  have hc : StrictMono chain := by
    apply strictMono_nat_of_lt_succ
    rintro (_ | _ | n)
    · exact aleph0_lt_continuum
    · exact continuum_lt_branches
    · exact Cardinal.cantor _
  refine ⟨Point, inferInstance, inferInstance, inferInstance, ?_⟩
  have hv : classicEightVec Point = fun i ↦
      chain ((![0, 1, 2, 2, 2, 1, 0, 2] : Fin 8 → ℕ) i) := by
    funext i
    fin_cases i
    · rfl
    · rfl
    · exact congrFun vector 0
    · exact congrFun vector 1
    · exact congrFun vector 2
    · exact congrFun vector 3
    · exact congrFun vector 4
    · exact congrFun vector 5
  rw [hv, denseRank8_comp_strictMono hc]
  decide

assert_standard_axioms vector
assert_standard_axioms rank_realised

end TopologyByExample.Cardinals.NodeTree
