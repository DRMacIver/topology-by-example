/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.Code
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Wip.FiniteT0FullEdgePath
public import TopologyByExample.Wip.FiniteT0FullGroupCertTorsionFree

/-!
# The edge-path presentation of a code as a certificate presentation

For the space of a code `c` (a finite T₀ space given by bit masks) and a rooted spanning tree of
its comparability graph given as plain data (`TreeData`: a root, a parent and a depth for each
label), this file computes the edge-path presentation of the fundamental group as a
certificate presentation `GroupCert.Pres` (`edgePres`), and proves once and for all that it
presents the fundamental group:

* `edgeList c`: the strictly comparable pairs `(a, b)`, listed by `b` and then by `a`; the
  generator of the pair `(a, b)` is its position `gidx c a b` in this list;
* `edgePres c t`: generators the pairs, relators `e_ab e_bc e_ac⁻¹` for each chain `a < b < c`
  (`triangleWords`) and the tree edges (`treeWords`);
* `TreeData.tree`: the rooted tree of a tree datum that passes the Boolean check `treeCheck`;
* `edgePathMulEquiv`: `EdgePathGroup (t.tree h) ≃* (edgePres c t).Group`, from
  `PresentedGroup.equivPresentedGroup` and the equality of relator sets
  (`image_relators_eq_relSet`);
* `fundamentalGroupMulEquiv`: `FundamentalGroup c.Space (t.rootPoint h) ≃* (edgePres c t).Group`;
* `pathConnectedSpace`: a valid tree datum shows that the space is path-connected;
* `edgePres_eq_edgePresT`: for evaluation by the kernel, `edgePres` rewritten with an explicit
  list of pairs and a packed table of generator indices (`IdxTable`), each checked once.

The second part transfers the four fundamental-group coordinates of the finite-space study
(simply connected; abelian, finite and torsion-free fundamental groups) along an isomorphism
`π₁(X, x₀) ≃* G` for a path-connected space `X`, and packs them in `Pi1Values`
(`Pi1Values.agrees_of_mulEquiv`). The generated files `FiniteT0FullPi1Cert*.lean` combine these
with Tietze certificates (`GroupCert.Tietze`) to presentations whose properties are certified.

The presentation is Barmak's edge-path presentation (*Algebraic Topology of Finite Topological
Spaces and Applications*, LNM 2032, §2.4), proved in `FiniteT0FullEdgePath.lean`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open CategoryTheory TopologyByExample.GroupCert TopologyByExample.FinitePoset.EdgePath

namespace TopologyByExample.FinitePoset

/-- The strict order of a code, decided from the order. -/
instance Code.instDecidableLTSpace (c : Code) : DecidableLT c.Space :=
  decidableLTOfDecidableLE

namespace Pi1Cert

/-! ### Strictly comparable pairs -/

variable (c : Code)

/-- The strict order on labels, as a Boolean: `a < b` and bit `a` of the row of `b` is set. -/
def ltb (a b : ℕ) : Bool := Nat.blt a b && bit (c.row b) a

variable {c}

theorem lt_iff_ltb {x y : c.Space} : x < y ↔ ltb c x.val y.val = true := by
  simp only [ltb, Bool.and_eq_true, Nat.blt_eq, bit_eq_testBit]
  constructor
  · intro h
    exact ⟨lt_of_le_of_ne (Code.val_le_of_le h.le) fun he ↦ h.ne (Code.Space.ext he), h.le⟩
  · rintro ⟨hv, hb⟩
    exact lt_of_le_not_ge hb fun hyx ↦ absurd (Code.val_le_of_le hyx) (not_le.mpr hv)

theorem lt_of_ltb {a b : ℕ} (h : ltb c a b = true) : a < b ∧ b < c.n := by
  simp only [ltb, Bool.and_eq_true, Nat.blt_eq, bit_eq_testBit] at h
  refine ⟨h.1, ?_⟩
  by_contra hb
  rw [c.row_of_le (not_lt.mp hb), Nat.zero_testBit] at h
  exact Bool.false_ne_true h.2

/-- The point of a label in range. -/
def pt {a : ℕ} (h : a < c.n) : c.Space := ⟨a, h⟩

theorem pt_lt_pt {a b : ℕ} (h : ltb c a b = true) :
    pt ((lt_of_ltb h).1.trans (lt_of_ltb h).2) < pt (lt_of_ltb h).2 :=
  lt_iff_ltb.mpr h

variable (c)

/-- The strictly comparable pairs `(a, b)`, listed by `b` and then by `a`. -/
def edgeList : List (ℕ × ℕ) :=
  (List.range c.n).flatMap fun b ↦ ((List.range b).filter fun a ↦ ltb c a b).map (·, b)

variable {c}

theorem mem_edgeList {a b : ℕ} : (a, b) ∈ edgeList c ↔ ltb c a b = true := by
  simp only [edgeList, List.mem_flatMap, List.mem_range, List.mem_map, List.mem_filter,
    Prod.mk.injEq]
  constructor
  · rintro ⟨b', -, a', ⟨-, h⟩, rfl, rfl⟩
    exact h
  · intro h
    exact ⟨b, (lt_of_ltb h).2, a, ⟨(lt_of_ltb h).1, h⟩, rfl, rfl⟩

theorem ltb_of_mem_edgeList {e : ℕ × ℕ} (h : e ∈ edgeList c) : ltb c e.1 e.2 = true :=
  mem_edgeList.mp h

theorem nodup_edgeList : (edgeList c).Nodup := by
  refine List.nodup_flatMap.mpr ⟨fun b _ ↦ ?_, ?_⟩
  · exact (List.nodup_range.filter _).map fun a a' h ↦ (Prod.mk.inj h).1
  · refine List.nodup_range.pairwise_of_forall_ne fun b _ b' _ hne ↦ ?_
    simp only [Function.onFun, List.disjoint_left, List.mem_map]
    rintro _ ⟨a, -, rfl⟩ ⟨a', -, h⟩
    exact hne (Prod.mk.inj h).2.symm

variable (c)

/-- The generator index of the pair `(a, b)`. -/
def gidx (a b : ℕ) : ℕ := (edgeList c).idxOf (a, b)

variable {c}

theorem gidx_lt {a b : ℕ} (h : ltb c a b = true) : gidx c a b < (edgeList c).length :=
  List.idxOf_lt_length_of_mem (mem_edgeList.mpr h)

/-- The generators of the edge-path group of a code are numbered by `gidx`. -/
def edgeEquiv : Edge c.Space ≃ Fin (edgeList c).length where
  toFun e := ⟨gidx c e.val.1.val e.val.2.val, gidx_lt (lt_iff_ltb.mp e.property)⟩
  invFun i :=
    have h := ltb_of_mem_edgeList (List.getElem_mem i.isLt)
    ⟨(pt ((lt_of_ltb h).1.trans (lt_of_ltb h).2), pt (lt_of_ltb h).2), lt_iff_ltb.mpr h⟩
  left_inv e := by
    obtain ⟨⟨x, y⟩, h⟩ := e
    have hm := mem_edgeList.mpr (lt_iff_ltb.mp h)
    have := List.getElem_idxOf (List.idxOf_lt_length_of_mem hm)
    apply Subtype.ext
    simp only [gidx, pt]
    rw [Prod.ext_iff] at this ⊢
    exact ⟨Code.Space.ext this.1, Code.Space.ext this.2⟩
  right_inv i := by
    apply Fin.ext
    simp only [gidx, pt]
    exact nodup_edgeList.idxOf_getElem i i.isLt

@[simp]
theorem edgeEquiv_apply (e : Edge c.Space) :
    (edgeEquiv e : ℕ) = gidx c e.val.1.val e.val.2.val := rfl

/-! ### Tree data -/

/-- A rooted spanning tree of the comparability graph, as plain data. -/
structure TreeData where
  /-- The label of the root. -/
  root : ℕ
  /-- The parent of each label (ignored at the root). -/
  parent : List ℕ
  /-- The depth of each label. -/
  depth : List ℕ

namespace TreeData

variable (t : TreeData)

/-- The parent of a label. -/
def par (v : ℕ) : ℕ := t.parent.getD v 0

/-- The depth of a label. -/
def dep (v : ℕ) : ℕ := t.depth.getD v 0

variable (c)

/-- The condition on one label other than the root: its parent is a strictly comparable
label of smaller depth. -/
def nodeOk (v : ℕ) : Bool :=
  (ltb c (t.par v) v || ltb c v (t.par v)) && Nat.blt (t.dep (t.par v)) (t.dep v)

/-- The tree datum is valid for `c`. -/
def check : Bool :=
  Nat.blt t.root c.n && (List.range c.n).all fun v ↦ Nat.beq v t.root || t.nodeOk c v

variable {c} {t}

theorem root_lt (h : t.check c = true) : t.root < c.n := by
  simp only [check, Bool.and_eq_true, Nat.blt_eq] at h
  exact h.1

theorem nodeOk_of_check (h : t.check c = true) {v : ℕ} (hv : v < c.n) (hr : v ≠ t.root) :
    t.nodeOk c v = true := by
  simp only [check, Bool.and_eq_true, List.all_eq_true, List.mem_range, Bool.or_eq_true,
    Nat.beq_eq] at h
  exact (h.2 v hv).resolve_left hr

theorem par_lt (h : t.check c = true) {v : ℕ} (hv : v < c.n) (hr : v ≠ t.root) :
    t.par v < c.n := by
  have := nodeOk_of_check h hv hr
  simp only [nodeOk, Bool.and_eq_true, Bool.or_eq_true] at this
  rcases this.1 with h' | h'
  · exact (lt_of_ltb h').1.trans hv
  · exact (lt_of_ltb h').2

/-- The root as a point. -/
def rootPoint (h : t.check c = true) : c.Space := ⟨t.root, root_lt h⟩

open scoped Classical in
/-- The parent function on points (the root is its own parent). -/
noncomputable def parentPoint (h : t.check c = true) (x : c.Space) : c.Space :=
  if hx : x.val = t.root then x else ⟨t.par x.val, par_lt h x.lt hx⟩

theorem parentPoint_val (h : t.check c = true) (x : c.Space) (hx : x ≠ rootPoint h) :
    (parentPoint h x).val = t.par x.val := by
  have hx' : x.val ≠ t.root := fun e ↦ hx (Code.Space.ext e)
  simp [parentPoint, hx']

/-- The rooted tree of a valid tree datum. -/
noncomputable def tree (h : t.check c = true) : RootedTree (rootPoint h) where
  parent := parentPoint h
  depth x := t.dep x.val
  comparable v hv := by
    have hv' : v.val ≠ t.root := fun e ↦ hv (Code.Space.ext e)
    have := nodeOk_of_check h v.lt hv'
    simp only [nodeOk, Bool.and_eq_true, Bool.or_eq_true] at this
    rw [lt_iff_ltb, lt_iff_ltb, parentPoint_val h v hv]
    exact this.1
  depth_lt v hv := by
    have hv' : v.val ≠ t.root := fun e ↦ hv (Code.Space.ext e)
    have := nodeOk_of_check h v.lt hv'
    simp only [nodeOk, Bool.and_eq_true, Nat.blt_eq] at this
    rw [parentPoint_val h v hv]
    exact this.2

end TreeData

/-! ### The presentation -/

variable (c)

/-- The relator word `e_ab e_bz e_az⁻¹` of a chain `a < b < z`. -/
def triangleWord (a b z : ℕ) : List ℕ := [2 * gidx c a b, 2 * gidx c b z, 2 * gidx c a z + 1]

/-- The triangle relators, one for each chain `a < b < z`. -/
def triangleWords : List (List ℕ) :=
  (edgeList c).flatMap fun e ↦
    ((List.range c.n).filter fun z ↦ ltb c e.2 z).map fun z ↦ triangleWord c e.1 e.2 z

/-- The relator word of the tree edge joining `v` to its parent. -/
def treeWord (t : TreeData) (v : ℕ) : List ℕ :=
  bif ltb c (t.par v) v then [2 * gidx c (t.par v) v] else [2 * gidx c v (t.par v)]

/-- The tree relators, one for each label other than the root. -/
def treeWords (t : TreeData) : List (List ℕ) :=
  ((List.range c.n).filter fun v ↦ decide (v ≠ t.root)).map (treeWord c t)

/-- The edge-path presentation of the space of `c` with respect to the tree datum `t`. -/
def edgePres (t : TreeData) : Pres := ⟨(edgeList c).length, triangleWords c ++ treeWords c t⟩

variable {c}

theorem evalWord_gen {k i : ℕ} (hi : i < k) :
    evalWord k [2 * i] = FreeGroup.of ⟨i, hi⟩ := by
  simp [evalWord, letter_two_mul hi]

theorem evalWord_triple {k i j l : ℕ} (hi : i < k) (hj : j < k) (hl : l < k) :
    evalWord k [2 * i, 2 * j, 2 * l + 1] =
      FreeGroup.of ⟨i, hi⟩ * FreeGroup.of ⟨j, hj⟩ * (FreeGroup.of ⟨l, hl⟩)⁻¹ := by
  have h : 2 * l + 1 = GroupCert.inv (2 * l) := by unfold GroupCert.inv; omega
  simp [evalWord, h, letter_inv, letter_two_mul hi, letter_two_mul hj, letter_two_mul hl,
    mul_assoc]

theorem ltb_trans {a b z : ℕ} (hab : ltb c a b = true) (hbz : ltb c b z = true) :
    ltb c a z = true := by
  have h1 := pt_lt_pt hab
  have h2 := pt_lt_pt hbz
  have : pt ((lt_of_ltb hab).1.trans (lt_of_ltb hab).2) < pt (lt_of_ltb hbz).2 :=
    h1.trans (by convert h2 using 1)
  exact lt_iff_ltb.mp this

/-! ### Fast evaluation

The kernel evaluates list traversals slowly, so searching `edgeList c` for each generator index
dominates the cost of evaluating `edgePres`. A certificate instead supplies the list of pairs
and a table of indices packed into one natural number (`IdxTable`), read with shifts; the
table is checked once against the list (`IdxTable.check`), and `edgePres_eq_edgePresT` replaces
the searches by table reads. -/

/-- A table of generator indices, `width` bits per pair `(a, b)` at position `a * n + b`. -/
structure IdxTable where
  /-- The bits per entry. -/
  width : ℕ
  /-- The packed entries. -/
  bits : ℕ

/-- The entry of the pair `(a, b)` for `n` points. -/
def IdxTable.look (tb : IdxTable) (n a b : ℕ) : ℕ :=
  (tb.bits >>> (tb.width * (a * n + b))) % 2 ^ tb.width

/-- Every pair of `E` has its position as its entry, from position `i` on. -/
def IdxTable.checkFrom (tb : IdxTable) (n : ℕ) : ℕ → List (ℕ × ℕ) → Bool
  | _, [] => true
  | i, e :: es => Nat.beq (tb.look n e.1 e.2) i && tb.checkFrom n (i + 1) es

theorem IdxTable.look_of_checkFrom (tb : IdxTable) (n : ℕ) :
    ∀ (i : ℕ) (E : List (ℕ × ℕ)), tb.checkFrom n i E = true → ∀ (j : ℕ) (h : j < E.length),
      tb.look n E[j].1 E[j].2 = i + j
  | _, [], _ => by simp
  | i, e :: es, h => by
    simp only [checkFrom, Bool.and_eq_true, Nat.beq_eq] at h
    intro j hj
    cases j with
    | zero => simpa using h.1
    | succ j =>
      have := look_of_checkFrom tb n (i + 1) es h.2 j (by simpa using hj)
      simp only [List.getElem_cons_succ]
      omega

/-- `edgePres` with the pairs given as a list and the indices read from a table. -/
def edgePresT (c : Code) (E : List (ℕ × ℕ)) (tb : IdxTable) (t : TreeData) : Pres :=
  ⟨E.length, (E.flatMap fun e ↦ ((List.range c.n).filter fun z ↦ ltb c e.2 z).map fun z ↦
      [2 * tb.look c.n e.1 e.2, 2 * tb.look c.n e.2 z, 2 * tb.look c.n e.1 z + 1]) ++
    ((List.range c.n).filter fun v ↦ decide (v ≠ t.root)).map fun v ↦
      bif ltb c (t.par v) v then [2 * tb.look c.n (t.par v) v]
      else [2 * tb.look c.n v (t.par v)]⟩

theorem look_eq_gidx {tb : IdxTable} (htb : tb.checkFrom c.n 0 (edgeList c) = true) {a b : ℕ}
    (hab : ltb c a b = true) : tb.look c.n a b = gidx c a b := by
  have hm := mem_edgeList.mpr hab
  have hi := List.idxOf_lt_length_of_mem hm
  have := tb.look_of_checkFrom c.n 0 _ htb _ hi
  rw [List.getElem_idxOf hi, Nat.zero_add] at this
  exact this

theorem edgePres_eq_edgePresT {E : List (ℕ × ℕ)} (hE : edgeList c = E) {tb : IdxTable}
    (htb : tb.checkFrom c.n 0 E = true) {t : TreeData} (ht : t.check c = true) :
    edgePres c t = edgePresT c E tb t := by
  subst hE
  simp only [edgePres, edgePresT, triangleWords, treeWords, triangleWord]
  congr 2
  · refine List.flatMap_congr fun e he ↦ List.map_congr_left fun z hz ↦ ?_
    have hab := ltb_of_mem_edgeList he
    have hbz := (List.mem_filter.mp hz).2
    rw [look_eq_gidx htb hab, look_eq_gidx htb hbz, look_eq_gidx htb (ltb_trans hab hbz)]
  · refine List.map_congr_left fun v hv ↦ ?_
    simp only [List.mem_filter, List.mem_range, decide_eq_true_eq] at hv
    have hok := TreeData.nodeOk_of_check ht hv.1 hv.2
    simp only [TreeData.nodeOk, Bool.and_eq_true, Bool.or_eq_true] at hok
    cases hb : ltb c (t.par v) v
    · rw [look_eq_gidx htb (hok.1.resolve_left (by simp [hb]))]
      simp [treeWord, hb]
    · rw [look_eq_gidx htb hb]
      simp [treeWord, hb]

theorem freeGroupCongr_of (e : Edge c.Space) :
    FreeGroup.freeGroupCongr edgeEquiv (FreeGroup.of e) = FreeGroup.of (edgeEquiv e) := by
  simp [FreeGroup.freeGroupCongr_apply]

theorem image_triangle (t : TreeData) (r : Triangle c.Space) :
    FreeGroup.freeGroupCongr edgeEquiv (triangleRelator r) ∈ (edgePres c t).relSet := by
  obtain ⟨⟨a, b, z⟩, hab, hbz⟩ := r
  have hab' := lt_iff_ltb.mp hab
  have hbz' := lt_iff_ltb.mp hbz
  have haz' := ltb_trans hab' hbz'
  refine ⟨triangleWord c a.val b.val z.val, List.mem_append_left _ ?_, ?_⟩
  · simp only [triangleWords, List.mem_flatMap, List.mem_map, List.mem_filter, List.mem_range]
    exact ⟨(a.val, b.val), mem_edgeList.mpr hab', z.val, ⟨z.lt, hbz'⟩, rfl⟩
  · simp only [triangleRelator, map_mul, map_inv, freeGroupCongr_of]
    exact evalWord_triple (gidx_lt hab') (gidx_lt hbz') (gidx_lt haz')

theorem treeWord_eq (t : TreeData) (h : t.check c = true) (v : c.Space)
    (hv : v ≠ TreeData.rootPoint h) :
    evalWord (edgePres c t).gens (treeWord c t v.val) =
      FreeGroup.freeGroupCongr edgeEquiv (FreeGroup.of ((TreeData.tree h).edge v hv)) := by
  have hp : ((TreeData.tree h).parent v).val = t.par v.val := TreeData.parentPoint_val h v hv
  rw [freeGroupCongr_of]
  cases hb : ltb c (t.par v.val) v.val
  · have hlt : ¬ (TreeData.tree h).parent v < v := by
      rw [lt_iff_ltb, hp, hb]
      exact Bool.false_ne_true
    have hb' : ltb c v.val (t.par v.val) = true := by
      rw [← hp]
      exact lt_iff_ltb.mp (((TreeData.tree h).comparable v hv).resolve_left hlt)
    simp only [RootedTree.edge, hlt, ↓reduceDIte, treeWord, hb, Bool.cond_false]
    refine (evalWord_gen (k := (edgeList c).length) (gidx_lt hb')).trans ?_
    congr 1
    apply Fin.ext
    simp [hp]
  · have hlt : (TreeData.tree h).parent v < v := by
      rw [lt_iff_ltb, hp, hb]
    simp only [RootedTree.edge, hlt, ↓reduceDIte, treeWord, hb, Bool.cond_true]
    refine (evalWord_gen (k := (edgeList c).length) (gidx_lt hb)).trans ?_
    congr 1
    apply Fin.ext
    simp [hp]

theorem image_relators_eq_relSet (t : TreeData) (h : t.check c = true) :
    FreeGroup.freeGroupCongr edgeEquiv '' (TreeData.tree h).relators =
      (edgePres c t).relSet := by
  ext x
  constructor
  · rintro ⟨_, ⟨r | ⟨v, hv⟩, rfl⟩, rfl⟩
    · exact image_triangle t r
    · refine ⟨treeWord c t v.val, List.mem_append_right _ ?_, treeWord_eq t h v hv⟩
      simp only [treeWords, List.mem_map, List.mem_filter, List.mem_range, decide_eq_true_eq]
      exact ⟨v.val, ⟨v.lt, fun e ↦ hv (Code.Space.ext e)⟩, rfl⟩
  · rintro ⟨w, hw, rfl⟩
    rcases List.mem_append.mp hw with hw | hw
    · simp only [triangleWords, List.mem_flatMap, List.mem_map, List.mem_filter,
        List.mem_range] at hw
      obtain ⟨⟨a, b⟩, he, z, ⟨hz, hbz⟩, rfl⟩ := hw
      have hab := mem_edgeList.mp he
      have hab' := pt_lt_pt hab
      have hbz' := pt_lt_pt hbz
      let tr : Triangle c.Space := ⟨(pt ((lt_of_ltb hab).1.trans (lt_of_ltb hab).2),
        pt (lt_of_ltb hab).2, pt hz), hab', by convert hbz' using 1⟩
      refine ⟨triangleRelator tr, ⟨.inl tr, rfl⟩, ?_⟩
      simp only [triangleRelator, map_mul, map_inv, freeGroupCongr_of]
      exact (evalWord_triple _ _ _).symm
    · simp only [treeWords, List.mem_map, List.mem_filter, List.mem_range,
        decide_eq_true_eq] at hw
      obtain ⟨v, ⟨hv, hr⟩, rfl⟩ := hw
      have hv' : (pt hv : c.Space) ≠ TreeData.rootPoint h := fun e ↦
        hr (congrArg Code.Space.val e)
      exact ⟨_, ⟨.inr ⟨pt hv, hv'⟩, rfl⟩, (treeWord_eq t h (pt hv) hv').symm⟩

/-- **The edge-path group of a code is the certificate presentation.** -/
noncomputable def edgePathMulEquiv (t : TreeData) (h : t.check c = true) :
    EdgePathGroup (TreeData.tree h) ≃* (edgePres c t).Group :=
  (PresentedGroup.equivPresentedGroup _ edgeEquiv).trans
    (@QuotientGroup.quotientMulEquivOfEq _ _ _ _ Subgroup.normalClosure_normal
      Subgroup.normalClosure_normal (congrArg Subgroup.normalClosure
        (image_relators_eq_relSet t h)))

/-- **The fundamental group of a code**, at the root of a valid tree datum, is presented by
`edgePres`. -/
noncomputable def fundamentalGroupMulEquiv (t : TreeData) (h : t.check c = true) :
    FundamentalGroup c.Space (TreeData.rootPoint h) ≃* (edgePres c t).Group :=
  (EdgePath.fundamentalGroupMulEquiv (TreeData.tree h)).trans (edgePathMulEquiv t h)

/-- A valid tree datum shows that the space of a code is path-connected. -/
theorem pathConnectedSpace (t : TreeData) (h : t.check c = true) : PathConnectedSpace c.Space := by
  have hj : ∀ v : c.Space, Joined (TreeData.rootPoint h) v := by
    intro v
    have r : Path.Homotopic.Quotient (TreeData.rootPoint h) v := (TreeData.tree h).route v
    induction r using Quotient.inductionOn with
    | h p => exact ⟨p⟩
  exact ⟨⟨TreeData.rootPoint h⟩, fun x y ↦ (hj x).symm.trans (hj y)⟩

/-! ### Transfer of the fundamental-group coordinates -/

section Transfer

variable {X : Type*} [TopologicalSpace X] [PathConnectedSpace X] {x₀ : X} {G : Type*}
  [Group G] (e : FundamentalGroup X x₀ ≃* G)

include e

/-- The fundamental group at any point, through the given isomorphism. -/
noncomputable def mulEquivAt (x : X) : FundamentalGroup X x ≃* G :=
  (FundamentalGroup.fundamentalGroupMulEquivOfPathConnected x x₀).trans e

theorem simplyConnectedSpace_iff_of_mulEquiv : SimplyConnectedSpace X ↔ Subsingleton G := by
  constructor
  · intro _
    exact e.symm.injective.subsingleton
  · intro _
    rw [simply_connected_iff_loops_nullhomotopic]
    refine ⟨inferInstance, fun x γ ↦ ?_⟩
    have : Subsingleton (FundamentalGroup X x) := (mulEquivAt e x).injective.subsingleton
    have h1 : FundamentalGroup.fromPath ⟦γ⟧ = (1 : FundamentalGroup X x) :=
      Subsingleton.elim _ _
    exact Quotient.exact (congrArg FundamentalGroup.toPath h1)

theorem abelianFundamentalGroupSpace_iff_of_mulEquiv :
    AbelianFundamentalGroupSpace X ↔ ∀ a b : G, a * b = b * a := by
  constructor
  · intro ⟨h⟩ a b
    apply e.symm.injective
    simp only [map_mul]
    exact h x₀ _ _
  · intro h
    refine ⟨fun x a b ↦ (mulEquivAt e x).injective ?_⟩
    simp only [map_mul]
    exact h _ _

theorem finiteFundamentalGroupSpace_iff_of_mulEquiv :
    FiniteFundamentalGroupSpace X ↔ Finite G := by
  constructor
  · intro ⟨h⟩
    have := h x₀
    exact Finite.of_equiv _ e.toEquiv
  · intro _
    exact ⟨fun x ↦ Finite.of_equiv _ (mulEquivAt e x).toEquiv.symm⟩

theorem torsionFreeFundamentalGroupSpace_iff_of_mulEquiv :
    TorsionFreeFundamentalGroupSpace X ↔ TorsionFree G := by
  constructor
  · intro ⟨h⟩
    exact TorsionFree.of_mulEquiv e.symm (h x₀)
  · intro h
    exact ⟨fun x ↦ TorsionFree.of_mulEquiv (mulEquivAt e x) h⟩

end Transfer

/-! ### Helpers for certificates -/

/-- Equal presentations present isomorphic groups. -/
def _root_.TopologyByExample.GroupCert.Pres.congrMulEquiv {P Q : Pres} (h : P = Q) :
    P.Group ≃* Q.Group :=
  h ▸ MulEquiv.refl P.Group

theorem _root_.TopologyByExample.GroupCert.Pres.eq_of_gens_rels {P Q : Pres}
    (h₁ : P.gens = Q.gens) (h₂ : P.rels = Q.rels) : P = Q := by
  cases P
  cases Q
  simp_all

/-- Split a list into chunks of sixteen (the format of derivation tables). -/
def chunk16 {α : Type*} : ℕ → List α → List (List α)
  | 0, _ => []
  | n + 1, l => if l.isEmpty then [] else l.take 16 :: chunk16 n (l.drop 16)

/-- The derivation with no lemmas: its table holds the relators only. -/
def _root_.TopologyByExample.GroupCert.Derivation.ofRels (P : Pres) : Derivation :=
  ⟨chunk16 P.rels.length P.rels, []⟩

section GroupFacts

variable {G : Type*}

theorem not_subsingleton_of_infinite (h : Infinite G) : ¬ Subsingleton G := fun _ ↦
  not_finite G

theorem not_subsingleton_of_ne {a b : G} (h : a ≠ b) : ¬ Subsingleton G := fun hs ↦
  h (hs.elim a b)

theorem not_subsingleton_of_card {n : ℕ} (h : Nat.card G = n) (hn : 1 < n) :
    ¬ Subsingleton G := fun _ ↦ by
  obtain ⟨⟨x⟩, -⟩ := Nat.card_pos_iff.mp (show 0 < Nat.card G by omega)
  have : Unique G := uniqueOfSubsingleton x
  rw [Nat.card_unique] at h
  omega

theorem not_finite_of_infinite (h : Infinite G) : ¬ Finite G := fun _ ↦ not_finite G

theorem not_comm_of_ne [Group G] {a b : G} (h : a * b ≠ b * a) : ¬ ∀ x y : G, x * y = y * x :=
  fun hc ↦ h (hc a b)

theorem not_comm_of_exists [Group G] (h : ∃ a b : G, a * b ≠ b * a) : ¬ ∀ x y : G, x * y = y * x :=
  fun hc ↦ by
    obtain ⟨a, b, hab⟩ := h
    exact hab (hc a b)

theorem comm_of_subsingleton [Group G] (h : Subsingleton G) (x y : G) : x * y = y * x := h.elim _ _

theorem finite_of_subsingleton (h : Subsingleton G) : Finite G := Finite.of_subsingleton

theorem torsionFree_of_subsingleton [Group G] (h : Subsingleton G) : TorsionFree G :=
  fun _ _ _ _ ↦ h.elim _ _

end GroupFacts

/-- Truth values of the four fundamental-group coordinates. -/
structure Pi1Values where
  /-- Simply connected. -/
  simplyConnected : Bool
  /-- Abelian fundamental groups. -/
  abelianFundamentalGroup : Bool
  /-- Finite fundamental groups. -/
  finiteFundamentalGroup : Bool
  /-- Torsion-free fundamental groups. -/
  torsionFreeFundamentalGroup : Bool

/-- The values agree with the four fundamental-group coordinates of `Y`. -/
structure Pi1Values.Agrees (v : Pi1Values) (Y : Type*) [TopologicalSpace Y] : Prop where
  simplyConnected : SimplyConnectedSpace Y ↔ v.simplyConnected = true
  abelianFundamentalGroup : AbelianFundamentalGroupSpace Y ↔ v.abelianFundamentalGroup = true
  finiteFundamentalGroup : FiniteFundamentalGroupSpace Y ↔ v.finiteFundamentalGroup = true
  torsionFreeFundamentalGroup :
    TorsionFreeFundamentalGroupSpace Y ↔ v.torsionFreeFundamentalGroup = true

/-- The four values of a path-connected space from facts about a group isomorphic to its
fundamental group. Each fact is given as a proof of the property or of its negation,
according to the value. -/
theorem Pi1Values.agrees_of_mulEquiv {X : Type*} [TopologicalSpace X] [PathConnectedSpace X]
    {x₀ : X} {G : Type*} [Group G] (e : FundamentalGroup X x₀ ≃* G) (v : Pi1Values)
    (hsc : Subsingleton G ↔ v.simplyConnected = true)
    (hab : (∀ a b : G, a * b = b * a) ↔ v.abelianFundamentalGroup = true)
    (hfin : Finite G ↔ v.finiteFundamentalGroup = true)
    (htf : TorsionFree G ↔ v.torsionFreeFundamentalGroup = true) : v.Agrees X where
  simplyConnected := (simplyConnectedSpace_iff_of_mulEquiv e).trans hsc
  abelianFundamentalGroup := (abelianFundamentalGroupSpace_iff_of_mulEquiv e).trans hab
  finiteFundamentalGroup := (finiteFundamentalGroupSpace_iff_of_mulEquiv e).trans hfin
  torsionFreeFundamentalGroup := (torsionFreeFundamentalGroupSpace_iff_of_mulEquiv e).trans htf

end Pi1Cert

end TopologyByExample.FinitePoset
