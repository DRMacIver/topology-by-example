/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.BranchCube
public import TopologyByExample.Cardinals.ClassicSixWitnesses
public import TopologyByExample.Cardinals.SpacesGchSuccessors
public import TopologyByExample.Cardinals.SparseTwin001

/-!
# `TopologyByExample.Cardinals.RankedCubeWitness`

Sparse DAG bundle of 5 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Cardinals.RankedCube
section _Consolidated_001

/-!
# A binary cube with ranked neighbourhoods

Keep ordinary cube neighbourhoods at every finite-support point. Adjoin dense
layers of points with infinite support, intersecting their cube neighbourhoods
with the tail starting at their own layer. The support condition in `Scheme`
will allow us to cover the points missed by a countable cover of the bottom
layer inside a single countable subcube.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.Cardinals.RankedCube

/-- The data for adding dense layers to the finite-support subspace of a binary cube. -/
structure Scheme (κ : Cardinal.{0}) where
  /-- Coordinates of the cube. -/
  J : Type
  /-- Indices of the additional points. -/
  Z : Type
  /-- The layer of each additional point. -/
  stage : Z → SuccOrdIdx κ
  /-- The coordinates of each additional point. -/
  code : Z → J → Bool
  /-- Distinct indices represent distinct points. -/
  inj : Function.Injective code
  /-- No additional point belongs to the bottom layer. -/
  infinite : ∀ z, {j | code z j = true}.Infinite
  /-- Each layer meets every nonempty cube open. -/
  hits : ∀ V : Set (J → Bool), IsOpen V → V.Nonempty →
    ∀ α, ∃ z, stage z = α ∧ code z ∈ V
  /-- Points whose supports meet a countable set infinitely often together use
  only countably many coordinates. -/
  reflect : ∀ C : Set J, C.Countable → ∃ S : Set J, S.Countable ∧
    ∀ z, ({j | code z j = true} ∩ C).Infinite → {j | code z j = true} ⊆ S
  /-- The number of coordinates. -/
  mk_j : #J = κ
  /-- The number of additional points. -/
  mk_z : #Z = Order.succ κ

variable {κ : Cardinal.{0}}

/-- The bottom layer and all the additional layers, with the ranked topology. -/
structure Point (s : Scheme κ) where
  /-- An ordinary finite-support point or an index for an additional point. -/
  val : BranchCube.finSupp s.J ⊕ s.Z

variable {s : Scheme κ}

/-- The underlying point of the binary cube. -/
def eval (x : Point s) : s.J → Bool :=
  x.val.elim Subtype.val s.code

/-- All finite-support points have rank below every additional layer. -/
def rank (x : Point s) : WithBot (SuccOrdIdx κ) :=
  x.val.elim (fun _ ↦ ⊥) fun z ↦ ↑(s.stage z)

@[simp]
theorem eval_inl (y : BranchCube.finSupp s.J) :
    eval (⟨.inl y⟩ : Point s) = y.val := rfl

@[simp]
theorem eval_inr (z : s.Z) : eval (⟨.inr z⟩ : Point s) = s.code z := rfl

@[simp]
theorem rank_inl (y : BranchCube.finSupp s.J) :
    rank (⟨.inl y⟩ : Point s) = ⊥ := rfl

@[simp]
theorem rank_inr (z : s.Z) : rank (⟨.inr z⟩ : Point s) = ↑(s.stage z) := rfl

/-- The projection to the cube distinguishes points even across the layers. -/
theorem eval_injective : Function.Injective (eval (s := s)) := by
  have hne (y : BranchCube.finSupp s.J) (z : s.Z) : y.val ≠ s.code z := by
    intro h
    exact s.infinite z (h ▸ show {j | y.val j = true}.Finite from y.property)
  rintro ⟨y | z⟩ ⟨y' | z'⟩ h
  · exact congrArg (fun a ↦ (⟨.inl a⟩ : Point s)) (Subtype.ext h)
  · exact (hne y z' h).elim
  · exact (hne y' z h.symm).elim
  · exact congrArg (fun a ↦ (⟨.inr a⟩ : Point s)) (s.inj h)

instance : TopologicalSpace (Point s) where
  IsOpen U :=
    ∀ x ∈ U, ∃ V : Set (s.J → Bool), IsOpen V ∧ eval x ∈ V ∧
      ∀ y : Point s, rank x ≤ rank y → eval y ∈ V → y ∈ U
  isOpen_univ _ _ := ⟨univ, isOpen_univ, trivial, fun _ _ _ ↦ trivial⟩
  isOpen_inter _ _ h₁ h₂ x hx := by
    obtain ⟨V₁, hV₁, hx₁, hsub₁⟩ := h₁ x hx.1
    obtain ⟨V₂, hV₂, hx₂, hsub₂⟩ := h₂ x hx.2
    exact ⟨V₁ ∩ V₂, hV₁.inter hV₂, ⟨hx₁, hx₂⟩,
      fun y hxy hy ↦ ⟨hsub₁ y hxy hy.1, hsub₂ y hxy hy.2⟩⟩
  isOpen_sUnion S hS x hx := by
    obtain ⟨U, hUS, hxU⟩ := mem_sUnion.mp hx
    obtain ⟨V, hV, hxV, hsub⟩ := hS U hUS x hxU
    exact ⟨V, hV, hxV, fun y hxy hy ↦ mem_sUnion.mpr ⟨U, hUS, hsub y hxy hy⟩⟩

/-- Basic neighbourhoods are the traces of cube opens on tails of layers. -/
theorem isOpen_iff {U : Set (Point s)} :
    IsOpen U ↔ ∀ x ∈ U, ∃ V : Set (s.J → Bool), IsOpen V ∧ eval x ∈ V ∧
      ∀ y : Point s, rank x ≤ rank y → eval y ∈ V → y ∈ U := Iff.rfl

/-- Cutting any cube open by a tail of layers gives a ranked open set. -/
theorem isOpen_tail_inter (α : WithBot (SuccOrdIdx κ)) {V : Set (s.J → Bool)}
    (hV : IsOpen V) : IsOpen {y : Point s | α ≤ rank y ∧ eval y ∈ V} :=
  isOpen_iff.mpr fun _ hx ↦ ⟨V, hV, hx.2, fun _ hxy hy ↦ ⟨hx.1.trans hxy, hy⟩⟩

/-- The projection onto cube coordinates is continuous. -/
theorem continuous_eval : Continuous (eval (s := s)) :=
  continuous_def.mpr fun V hV ↦ isOpen_iff.mpr fun _ hx ↦ ⟨V, hV, hx, fun _ _ hy ↦ hy⟩

instance : T2Space (Point s) where
  t2 a b hne := by
    obtain ⟨U, V, hU, hV, ha, hb, hdisj⟩ := t2_separation (eval_injective.ne hne)
    exact ⟨eval ⁻¹' U, eval ⁻¹' V, hU.preimage continuous_eval, hV.preimage continuous_eval,
      ha, hb, hdisj.preimage _⟩

end TopologyByExample.Cardinals.RankedCube

end
end _Consolidated_001

-- Source: TopologyByExample.Cardinals.RankedCubePaths
section _Consolidated_002

/-!
# Paths with prescribed finite restrictions

Give each finite prescription a fresh root. At each stage add to its positive
coordinates the path from that root determined by the stage. A countable
set of coordinates can see infinitely many nodes of a path only if its
downward closure contains that entire path. Root labels then determine the
finite modifications too.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.Cardinals.RankedCube

variable {K A : Type}

private abbrev Coord (K : Type) := K × List K
private abbrev Task (K : Type) := Finset (Coord K) × Finset (Coord K)

private theorem mk_coord [Infinite K] : #(Coord K) = #K := by
  rw [mk_prod, lift_id, lift_id, mk_list_eq_mk, Cardinal.mul_eq_self (aleph0_le_mk K)]

private theorem mk_task [Infinite K] : #(Task K) = #K := by
  rw [mk_prod, lift_id, mk_finset_of_infinite, mk_coord, Cardinal.mul_eq_self (aleph0_le_mk K)]

/-- Choose distinct labels avoiding all the roots mentioned in each prescription. -/
private theorem roots [Infinite K] :
    ∃ r : Task K → K, Function.Injective r ∧ ∀ d, ∀ j ∈ d.1, j.1 ≠ r d := by
  classical
  have he : #(Task K × ℕ) = #K := by
    rw [mk_prod, lift_id, lift_id, mk_task, mk_nat, mul_eq_max (aleph0_le_mk K) le_rfl,
      max_eq_left (aleph0_le_mk K)]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  have ex (d : Task K) : ∃ n : ℕ, ∀ j ∈ d.1, j.1 ≠ e (d, n) := by
    have hi : (range fun n ↦ e (d, n)).Infinite :=
      infinite_range_of_injective (fun _ _ h ↦ congrArg Prod.snd (e.injective h))
    obtain ⟨_, ⟨n, rfl⟩, hn⟩ := (hi.sdiff (d.1.finite_toSet.image Prod.fst)).nonempty
    exact ⟨n, fun j hj h ↦ hn ⟨j, hj, h⟩⟩
  choose n hn using ex
  exact ⟨fun d ↦ e (d, n d), fun _ _ h ↦ congrArg Prod.fst (e.injective h), hn⟩

private def node (r : K) (f : ℕ → K) (n : ℕ) : Coord K := (r, (List.range n).map f)

private theorem path_inf (r : K) (f : ℕ → K) : (range (node r f)).Infinite := by
  apply infinite_range_of_injective
  intro n m h
  simpa [node] using congrArg (fun j : Coord K ↦ j.2.length) h

private def supp (r : Task K → K) (f : A → ℕ → K) (z : Task K × A) : Set (Coord K) :=
  (z.1.2 : Set (Coord K)) ∪ range (node (r z.1) (f z.2))

private theorem supp_inf (r : Task K → K) (f : A → ℕ → K) (z : Task K × A) :
    (supp r f z).Infinite := (path_inf _ _).mono subset_union_right

private theorem long_node {r : K} {f : ℕ → K} {C : Set (Coord K)}
    (h : (range (node r f) ∩ C).Infinite) (n : ℕ) :
    ∃ m ≥ n, node r f m ∈ C := by
  obtain ⟨_, ⟨⟨m, rfl⟩, hm⟩, hlt⟩ :=
    (h.sdiff ((finite_lt_nat n).image (node r f))).nonempty
  exact ⟨m, le_of_not_gt fun hmn ↦ hlt ⟨m, hmn, rfl⟩, hm⟩

private theorem supp_inj {r : Task K → K} {f : A → ℕ → K} (hr : Function.Injective r)
    (hf : Function.Injective f) : Function.Injective (supp r f) := by
  intro x y h
  have hpath : (range (node (r x.1) (f x.2)) ∩ range (node (r y.1) (f y.2))).Infinite := by
    apply ((path_inf (r x.1) (f x.2)).sdiff y.1.2.finite_toSet).mono
    intro j hj
    refine ⟨hj.1, ?_⟩
    have hy : j ∈ supp r f y := h ▸ (show j ∈ supp r f x from Or.inr hj.1)
    exact Or.resolve_left hy hj.2
  obtain ⟨_, ⟨_, h₁⟩, ⟨_, h₂⟩⟩ := hpath.nonempty
  refine Prod.ext (hr (congrArg Prod.fst (h₁.trans h₂.symm))) (hf ?_)
  funext i
  obtain ⟨m, hm, n, hn⟩ := long_node hpath (i + 1)
  have he : n = m := by simpa [node] using congrArg (fun j : Coord K ↦ j.2.length) hn
  subst n
  have eq := congrArg Prod.snd hn
  simpa [node, List.getElem?_map, List.getElem?_range (show i < m from hm)] using
    congrArg (fun l : List K ↦ l[i]?) eq.symm

private theorem reflect {r : Task K → K} (hr : Function.Injective r) (f : A → ℕ → K)
    (C : Set (Coord K)) (hc : C.Countable) :
    ∃ S : Set (Coord K), S.Countable ∧ ∀ z, (supp r f z ∩ C).Infinite → supp r f z ⊆ S := by
  let P := ⋃ j ∈ C, range (fun n : ℕ ↦ (j.1, j.2.take n))
  let D := r ⁻¹' (Prod.fst '' C)
  let Q := ⋃ d ∈ D, (d.2 : Set (Coord K))
  have hp : P.Countable := hc.biUnion fun _ _ ↦ countable_range _
  have hq : Q.Countable :=
    ((hc.image Prod.fst).preimage hr).biUnion fun d _ ↦ d.2.countable_toSet
  refine ⟨P ∪ Q, hp.union hq, fun z hz ↦ ?_⟩
  have hi : (range (node (r z.1) (f z.2)) ∩ C).Infinite := by
    refine (hz.sdiff z.1.2.finite_toSet).mono fun j hj ↦ ?_
    exact ⟨Or.resolve_left hj.1.1 hj.2, hj.1.2⟩
  rintro j (hj | ⟨n, rfl⟩)
  · obtain ⟨m, _, hm⟩ := long_node hi 0
    exact Or.inr (mem_iUnion₂.mpr ⟨z.1, ⟨_, hm, rfl⟩, hj⟩)
  · obtain ⟨m, hnm, hm⟩ := long_node hi n
    refine Or.inl (mem_iUnion₂.mpr ⟨_, hm, n, ?_⟩)
    dsimp [node]
    rw [← List.map_take, List.take_range, min_eq_left hnm]

/-- At a cardinal with more countable sequences than elements, the corresponding
successor can index the stages of a scheme. -/
theorem exists_scheme {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) (h : κ < κ ^ ℵ₀) :
    Nonempty (Scheme κ) := by
  classical
  have : Infinite κ.out := aleph0_le_mk_iff.mp (by rwa [mk_out])
  have hle : #(SuccOrdIdx κ) ≤ #(ℕ → κ.out) := by
    simp only [mk_succOrdIdx, mk_arrow, lift_id, mk_out, mk_nat]
    exact Order.succ_le_of_lt h
  obtain ⟨f⟩ := hle
  obtain ⟨r, hr, havoid⟩ := roots (K := κ.out)
  let p := supp r f
  let g (z : Task κ.out × SuccOrdIdx κ) (j : Coord κ.out) := decide (j ∈ p z)
  have hg (z) : {j | g z j = true} = p z := by ext; simp [g]
  refine ⟨{
    J := Coord κ.out
    Z := Task κ.out × SuccOrdIdx κ
    stage := Prod.snd
    code := g
    inj := ?_
    infinite := fun z ↦ by rw [hg]; exact supp_inf _ _ _
    hits := ?_
    reflect := fun C hc ↦ ?_
    mk_j := mk_coord.trans (mk_out _)
    mk_z := ?_
  }⟩
  · intro x y he
    apply supp_inj hr f.injective
    change p x = p y
    rw [← hg, he, hg]
  · intro V hV ⟨x, hx⟩ α
    obtain ⟨F, t, ht, hsub⟩ := isOpen_pi_iff.mp hV x hx
    let d := (F, F.filter (fun j ↦ x j = true))
    refine ⟨(d, α), rfl, hsub fun i hi ↦ ?_⟩
    have hnot : i ∉ range (node (r d) (f α)) := by
      rintro ⟨m, he⟩
      exact havoid d i hi (congrArg Prod.fst he.symm)
    have he : g (d, α) i = x i := by
      simp only [g, p, supp, mem_union, hnot, or_false]
      have hiF : i ∈ F := hi
      simp [d, hiF]
    rw [he]
    exact (ht i hi).2
  · simpa only [hg] using reflect hr f C hc
  · rw [mk_prod, lift_id, lift_id, mk_task, mk_out, mk_succOrdIdx]
    rw [mul_eq_max hκ (hκ.trans (Order.le_succ _)), max_eq_right (Order.le_succ _)]

end TopologyByExample.Cardinals.RankedCube

end
end _Consolidated_002

-- Source: TopologyByExample.Cardinals.RankedCubeLindelof
section _Consolidated_003

/-!
# Lindelöfness of the ranked cube

Use countably many cylinders to cover the finite-support part. Outside them a
point must have infinite support even on the countably many named coordinates.
The reflection hypothesis confines all these remaining points to a countable
subcube. There the cube topology has a countable basis. For each basic set,
a single cover member suffices from the least possible rank onwards.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.Cardinals.RankedCube

variable {κ : Cardinal.{0}}

/-- A countable subcube remains Lindelöf after refining by the rank tails. -/
theorem isLindelof_supported (s : Scheme κ) {S : Set s.J} (hS : S.Countable) :
    IsLindelof {x : Point s | {j | eval x j = true} ⊆ S} := by
  classical
  let A := {x : Point s | {j | eval x j = true} ⊆ S}
  let res (x : Point s) (j : S) := eval x j.val
  let extend (f : S → Bool) (j : s.J) := if h : j ∈ S then f ⟨j, h⟩ else false
  have hext : Continuous extend := by
    apply continuous_pi
    intro j
    by_cases hj : j ∈ S
    · simpa only [extend, dite_eq_left hj] using (continuous_apply (⟨j, hj⟩ : S) :
        Continuous fun f : S → Bool ↦ f ⟨j, hj⟩)
    · simpa only [extend, dite_eq_right hj] using
        (continuous_const : Continuous fun _ : S → Bool ↦ false)
  have hinv (x : Point s) (hx : x ∈ A) : extend (res x) = eval x := by
    funext j
    by_cases hj : j ∈ S
    · simp [extend, hj, res]
    · have hfalse : eval x j ≠ true := fun h ↦ hj (hx h)
      simp [extend, hj, hfalse]
  have : Countable S := hS.to_subtype
  obtain ⟨B, hB, _, hbase⟩ := exists_countable_basis (S → Bool)
  have : Countable B := hB.to_subtype
  apply isLindelof_of_countable_subcover
  intro ι U hU hcov
  let R (b : B) : Set (WithBot (SuccOrdIdx κ)) :=
    {a | ∃ i, ∀ y ∈ A, a ≤ rank y → res y ∈ b.val → y ∈ U i}
  have hpick (b : {b : B // (R b).Nonempty}) :
      ∃ i, ∀ a ∈ R b.val, ∀ y ∈ A, a ≤ rank y → res y ∈ b.val.val → y ∈ U i := by
    obtain ⟨i, hi⟩ := WellFounded.min_mem wellFounded_lt (R b.val) b.property
    refine ⟨i, fun a ha y hy hay hby ↦ hi y hy ?_ hby⟩
    exact le_trans (not_lt.mp (WellFounded.not_lt_min wellFounded_lt (R b.val) ha)) hay
  choose pick hpick using hpick
  refine ⟨range pick, countable_range _, ?_⟩
  intro x hx
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hx)
  obtain ⟨V, hV, hxV, hsub⟩ := isOpen_iff.mp (hU i) x hi
  have hxext : res x ∈ extend ⁻¹' V := by rwa [mem_preimage, hinv x hx]
  obtain ⟨b, hb, hxb, hbV⟩ := hbase.mem_nhds_iff.mp ((hV.preimage hext).mem_nhds hxext)
  have hR : rank x ∈ R ⟨b, hb⟩ := by
    refine ⟨i, fun y hy hxy hyb ↦ hsub y hxy ?_⟩
    rw [← hinv y hy]
    exact hbV hyb
  let Bx : {b : B // (R b).Nonempty} := ⟨⟨b, hb⟩, rank x, hR⟩
  exact mem_biUnion (mem_range_self Bx) (hpick Bx (rank x) hR x hx le_rfl hxb)

/-- A countable part of any open cover contains all points whose support meets
a certain countable coordinate set in only finitely many points. -/
private theorem cover_finite_trace (s : Scheme κ) {ι : Type} (U : ι → Set (Point s))
    (hU : ∀ i, IsOpen (U i)) (hcov : univ ⊆ ⋃ i, U i) :
    ∃ t : Set ι, t.Countable ∧ ∃ C : Set s.J, C.Countable ∧
      ∀ x : Point s, ({j | eval x j = true} ∩ C).Finite → x ∈ ⋃ i ∈ t, U i := by
  classical
  have hcyl (y : BranchCube.finSupp s.J) :
      ∃ (i : ι) (V : Set (s.J → Bool)), IsOpen V ∧ y.val ∈ V ∧
        ∀ x : Point s, eval x ∈ V → x ∈ U i := by
    let p : Point s := ⟨.inl y⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_univ p))
    obtain ⟨V, hV, hy, hsub⟩ := isOpen_iff.mp (hU i) p hi
    exact ⟨i, V, hV, hy, fun x ↦ hsub x bot_le⟩
  choose i V hV hmem hsub using hcyl
  have hcover : BranchCube.finSupp s.J ⊆ ⋃ y, V y :=
    fun y hy ↦ mem_iUnion.mpr ⟨⟨y, hy⟩, hmem _⟩
  obtain ⟨T, hT, C, hC, hTC⟩ := BranchCube.cover_on_coordinates
    (BranchCube.isSigmaCompact_finSupp s.J).isLindelof V hV hcover
  refine ⟨i '' T, hT.image _, C, hC, ?_⟩
  intro x hx
  let y (j : s.J) := if j ∈ C then eval x j else false
  have hy : y ∈ BranchCube.finSupp s.J := by
    refine hx.subset ?_
    intro j hj
    by_cases hjC : j ∈ C
    · exact ⟨by simpa [y, hjC] using hj, hjC⟩
    · simp [y, hjC] at hj
  have heq : EqOn (eval x) y C := fun j hj ↦ (ite_eq_left hj).symm
  obtain ⟨p, hp, hxp⟩ := mem_iUnion₂.mp (hTC y hy (eval x) heq)
  exact mem_biUnion (mem_image_of_mem i hp) (hsub p x hxp)

/-- The ranked cube is Lindelöf. -/
theorem lindelof (s : Scheme κ) : LindelofSpace (Point s) := by
  apply isLindelof_univ_iff.mp
  apply isLindelof_of_countable_subcover
  intro ι U hU hcov
  obtain ⟨t, ht, C, hC, htrace⟩ := cover_finite_trace s U hU hcov
  obtain ⟨S, hS, hreflect⟩ := s.reflect C hC
  obtain ⟨r, hr, hrcov⟩ := (isLindelof_supported s hS).elim_countable_subcover U hU
    (subset_univ _ |>.trans hcov)
  refine ⟨t ∪ r, ht.union hr, ?_⟩
  intro x _
  by_cases hx : ({j | eval x j = true} ∩ C).Finite
  · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (htrace x hx)
    exact mem_biUnion (Or.inl hi : i ∈ t ∪ r) hxi
  · have hxs : {j | eval x j = true} ⊆ S := by
      obtain ⟨y | z⟩ := x
      · exact (hx (y.property.inter_of_left C)).elim
      · exact hreflect z hx
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hrcov hxs)
    exact mem_biUnion (Or.inr hi : i ∈ t ∪ r) hxi

end TopologyByExample.Cardinals.RankedCube

end
end _Consolidated_003

-- Source: TopologyByExample.Cardinals.RankedCubeBounds
section _Consolidated_004

/-!
# Size, density, weight, cellularity and character of the ranked cube

Any two basic neighbourhoods whose cube opens meet also meet in a common
layer. This transfers countable cellularity from the cube, even though
every dense set must meet arbitrarily late layers. The character remains
that of the cube, as witnessed by the all-zero point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.Cardinals.RankedCube

variable {κ : Cardinal.{0}} (s : Scheme κ)

/-- The additional layers already account for the full cardinality. -/
theorem mk_point (hκ : ℵ₀ ≤ κ) : #(Point s) = Order.succ κ := by
  have : Infinite s.J := aleph0_le_mk_iff.mp (hκ.trans_eq s.mk_j.symm)
  let e : Point s ≃ BranchCube.finSupp s.J ⊕ s.Z :=
    ⟨Point.val, Point.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [mk_congr e, mk_sum, lift_id, lift_id, s.mk_z]
  exact Cardinal.add_eq_right (hκ.trans (Order.le_succ κ))
    (((BranchCube.mk_finSupp_le s.J).trans_eq s.mk_j).trans (Order.le_succ κ))

/-- A scheme on infinitely many coordinates gives an infinite space. -/
theorem infinite (hκ : ℵ₀ ≤ κ) : Infinite (Point s) :=
  aleph0_le_mk_iff.mp ((hκ.trans (Order.le_succ κ)).trans_eq (mk_point s hκ).symm)

/-- The floored size is the successor of the number of coordinates. -/
theorem card_eq (hκ : ℵ₀ ≤ κ) : card (Point s) = Order.succ κ := by
  have := infinite s hκ
  rw [card_eq_mk, mk_point s hκ]

/-- Replace the bottom rank with any fixed layer when taking upper bounds. -/
private noncomputable def layer (x : Point s) : SuccOrdIdx κ :=
  (rank x).unbotD (ofOrd κ.ord (ord_strictMono (Order.lt_succ κ)))

private theorem rank_le_layer (x : Point s) : rank x ≤ ↑(layer s x) :=
  WithBot.le_coe_unbotD _ _

/-- Every set of at most `κ` points misses a nonempty open tail. -/
theorem density_eq (hκ : ℵ₀ ≤ κ) : density (Point s) = Order.succ κ := by
  refine le_antisymm ((density_le_card _).trans_eq (card_eq s hκ)) ?_
  by_contra! hlt
  obtain ⟨D, hD, hcard⟩ := exists_dense_mk_le_density (Point s)
  have hsmall : #(layer s '' D) ≤ κ :=
    mk_image_le.trans (hcard.trans (Order.lt_succ_iff.mp hlt))
  obtain ⟨γ, hγ⟩ := exists_strict_upper_bound_succOrdIdx hκ hsmall
  obtain ⟨z, hz, _⟩ := s.hits univ isOpen_univ univ_nonempty γ
  obtain ⟨x, hx, hxD⟩ := dense_iff_inter_open.mp hD _
    (isOpen_tail_inter (s := s) γ isOpen_univ)
    ⟨⟨.inr z⟩, by simp [hz]⟩
  exact (not_lt.mpr (WithBot.coe_le_coe.mp (hx.1.trans (rank_le_layer s x))))
    (hγ _ ⟨x, hxD, rfl⟩)

/-- A common layer witnesses every intersection of two underlying cube opens. -/
theorem cellularity_eq : cellularity (Point s) = ℵ₀ := by
  refine le_antisymm ((cellularity_le_iff le_rfl).mpr ?_) (aleph0_le_cellularity _)
  intro U hopen hdisj
  have hchoose : ∀ u : U, ∃ (α : SuccOrdIdx κ) (V : Set (s.J → Bool)),
      IsOpen V ∧ V.Nonempty ∧ ∀ z : s.Z, α ≤ s.stage z → s.code z ∈ V →
        (⟨.inr z⟩ : Point s) ∈ u.val := by
    intro u
    obtain ⟨x, hx⟩ := (hopen u.val u.property).2
    obtain ⟨V, hV, hxV, hsub⟩ := isOpen_iff.mp (hopen u.val u.property).1 x hx
    exact ⟨layer s x, V, hV, ⟨eval x, hxV⟩, fun z hz h ↦
      hsub ⟨.inr z⟩ ((rank_le_layer s x).trans (WithBot.coe_le_coe.mpr hz)) h⟩
  choose α V hV hne hsub using hchoose
  have hd (u v : U) (huv : u ≠ v) : Disjoint (V u) (V v) := by
    refine Set.disjoint_left.mpr fun p hp hq ↦ ?_
    obtain ⟨z, hz, hzu, hzv⟩ :=
      s.hits _ ((hV u).inter (hV v)) ⟨p, hp, hq⟩ (max (α u) (α v))
    have h := hdisj u.property v.property (fun h ↦ huv (Subtype.ext h))
    exact Set.disjoint_left.mp h (hsub u z (hz ▸ le_max_left _ _) hzu)
      (hsub v z (hz ▸ le_max_right _ _) hzv)
  have hinj : Function.Injective V := by
    intro u v h
    by_contra huv
    obtain ⟨p, hp⟩ := hne u
    exact Set.disjoint_left.mp (hd u v huv) hp (h ▸ hp)
  have e : (s.J → Bool) ≃ₜ CantorCube (#s.J) :=
    Homeomorph.piCongrLeft (Y := fun _ ↦ Bool) (outMkEquiv (α := s.J)).symm
  rw [← mk_range_eq V hinj, ← CantorCube.cellularity_eq (#s.J), ← cellularity_homeomorph e]
  refine mk_le_cellularity ?_ ?_
  · rintro _ ⟨u, rfl⟩
    exact ⟨hV u, hne u⟩
  · rintro _ ⟨u, rfl⟩ _ ⟨v, rfl⟩ h
    exact hd u v (fun he ↦ h (congrArg V he))

/-- Intersect a cube local base with the tail at the point. -/
theorem character_le (hκ : ℵ₀ ≤ κ) : character (Point s) ≤ κ := by
  have e : (s.J → Bool) ≃ₜ CantorCube (#s.J) :=
    Homeomorph.piCongrLeft (Y := fun _ ↦ Bool) (outMkEquiv (α := s.J)).symm
  have hχ : character (s.J → Bool) = κ := by
    rw [character_homeomorph e, s.mk_j, CantorCube.character_eq hκ]
  rw [character_le_iff hκ]
  intro x
  obtain ⟨B, hopen, hbase, hcard⟩ := exists_nhds_basis_mk_eq_localCharacter (eval x)
  let f (b : Set (s.J → Bool)) := {y : Point s | rank x ≤ rank y ∧ eval y ∈ b}
  refine ⟨f '' B, ?_, ?_, mk_image_le.trans ?_⟩
  · rintro _ ⟨b, hb, rfl⟩
    exact ⟨isOpen_tail_inter _ (hopen b hb).1, le_rfl, (hopen b hb).2⟩
  · intro U hU hxU
    obtain ⟨V, hV, hxV, hsub⟩ := isOpen_iff.mp hU x hxU
    obtain ⟨b, hb, hbV⟩ := hbase V hV hxV
    exact ⟨f b, ⟨b, hb, rfl⟩, fun y hy ↦ hsub y hy.1 (hbV hy.2)⟩
  · exact hcard.le.trans ((localCharacter_le_character _).trans_eq hχ)

/-- Every local base at zero collectively controls every coordinate. -/
theorem character_eq (hκ : ℵ₀ ≤ κ) : character (Point s) = κ := by
  classical
  refine le_antisymm (character_le s hκ) ?_
  let x : Point s := ⟨.inl ⟨fun _ ↦ false, by simp [BranchCube.finSupp]⟩⟩
  obtain ⟨B, hopen, hbase, hcard⟩ := exists_nhds_basis_mk_eq_localCharacter x
  have hcyl : ∀ b : B, ∃ F : Finset s.J, ∀ y : Point s,
      (∀ j ∈ F, eval y j = false) → y ∈ b.val := by
    intro b
    obtain ⟨V, hV, hxV, hsub⟩ := isOpen_iff.mp (hopen b.val b.property).1 x
      (hopen b.val b.property).2
    obtain ⟨F, t, ht, hF⟩ := isOpen_pi_iff.mp hV (eval x) hxV
    refine ⟨F, fun y hy ↦ hsub y bot_le (hF fun j hj ↦ ?_)⟩
    rw [hy j hj]
    exact (ht j hj).2
  choose F hF using hcyl
  have hcov : (univ : Set s.J) ⊆ ⋃ b : B, (F b : Set s.J) := by
    intro i _
    have hU : IsOpen {y : Point s | eval y i = false} :=
      ((isOpen_discrete ({false} : Set Bool)).preimage
        (continuous_apply i : Continuous fun f : s.J → Bool ↦ f i)).preimage continuous_eval
    obtain ⟨b, hb, hsub⟩ := hbase _ hU rfl
    refine mem_iUnion.mpr ⟨⟨b, hb⟩, ?_⟩
    by_contra hi
    let y : Point s := ⟨.inl ⟨fun j ↦ decide (j = i), by simp [BranchCube.finSupp]⟩⟩
    have hy : y ∈ b := hF ⟨b, hb⟩ y fun j hj ↦ by
      have hji : j ≠ i := fun h ↦ hi (h ▸ hj)
      simp [y, hji]
    have hbad : eval y i = false := hsub hy
    simp [y] at hbad
  calc
    κ = #(univ : Set s.J) := by rw [mk_univ, s.mk_j]
    _ ≤ #(⋃ b : B, (F b : Set s.J)) := mk_le_mk_of_subset hcov
    _ ≤ #B * ℵ₀ := (mk_iUnion_le _).trans
      (mul_le_mul' le_rfl (ciSup_le' fun b ↦ (lt_aleph0_of_finite _).le))
    _ ≤ character (Point s) * ℵ₀ :=
      mul_le_mul' (hcard.le.trans (localCharacter_le_character x)) le_rfl
    _ = character (Point s) := Cardinal.mul_eq_left (aleph0_le_character _)
      (aleph0_le_character _) aleph0_ne_zero

/-- The lower bound from density coincides with the local-base upper bound. -/
theorem weight_eq (hκ : ℵ₀ ≤ κ) : weight (Point s) = Order.succ κ := by
  refine le_antisymm ((weight_le_max_card_character _).trans ?_)
    ((density_eq s hκ).ge.trans (density_le_weight _))
  rw [card_eq s hκ, character_eq s hκ, max_eq_left (Order.le_succ κ)]

end TopologyByExample.Cardinals.RankedCube

end
end _Consolidated_004

-- Source: TopologyByExample.Cardinals.RankedCubeWitness
section _Consolidated_005

/-!
# Singular character strictly below density

The ranked cube has small cellularity and Lindelöf degree. By adding two
summands we can vary these independently below the character. At the first
limit beth this gives eleven unconditional profiles, and nine more when
the continuum is large.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals.RankedCube

/-- The ranked cube can have singular character and strictly larger density
even when the space is Lindelöf with countable cellularity. -/
theorem exists_vec {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) (h : κ < κ ^ ℵ₀) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, Order.succ κ, Order.succ κ, ℵ₀, κ, Order.succ κ] := by
  obtain ⟨s⟩ := exists_scheme hκ h
  have hL := (lindelofDegree_eq_aleph0_iff (X := Point s)).mpr (lindelof s)
  refine ⟨Point s, inferInstance, infinite s hκ, inferInstance, ?_⟩
  ext i
  fin_cases i <;> simp [classicSixVec, cellularity_eq s, density_eq s hκ, weight_eq s hκ, hL,
    character_eq s hκ, card_eq s hκ]

/-- Vary the cellularity and Lindelöf degree independently by taking sums. -/
theorem exists_sum {κ μ ν : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) (h : κ < κ ^ ℵ₀)
    (hμ : ℵ₀ ≤ μ) (hν : ℵ₀ ≤ ν) (hm : μ ≤ κ) (hn : ν ≤ κ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![μ, Order.succ κ, Order.succ κ, ν, κ, Order.succ κ] := by
  obtain ⟨X, t, hi, ht, hv⟩ := exists_vec hκ h
  have hf : classicSixVec (FortCard μ) = ![μ, μ, μ, ℵ₀, μ, μ] := by
    ext i
    fin_cases i <;> simp [classicSixVec, FortCard.cellularity_eq hμ, FortCard.density_eq hμ,
      FortCard.weight_eq hμ, FortCard.lindelofDegree_eq, FortCard.character_eq hμ,
      FortCard.card_eq hμ]
  have : T2Space (FinalSegCantor ν hν) := FinalSegCantor.t2Space hν
  refine ⟨(X ⊕ FortCard μ) ⊕ FinalSegCantor ν hν, inferInstance, inferInstance,
    inferInstance, ?_⟩
  ext i
  rw [classicSixVec_sum, classicSixVec_sum, hv, hf, classicSixVec_finalSegCantor hν]
  have hm' := hm.trans (Order.le_succ κ)
  have hn' := Order.succ_le_succ hn
  fin_cases i <;> simp [max_eq_right hμ, max_eq_left hμ, max_eq_right hν,
    max_eq_left hm', max_eq_left hn', max_eq_left hm, max_eq_left hn]

private noncomputable def chain (a b c : Cardinal.{0}) : ℕ → Cardinal.{0}
  | 0 => ℵ₀
  | 1 => a
  | 2 => b
  | 3 => c
  | n + 4 => singSuccChain (n + 3)

private theorem chain_strict {a b c : Cardinal.{0}} (ha : ℵ₀ < a) (hb : a < b)
    (hc : b < c) (hd : c < bethOmega) : StrictMono (chain a b c) := by
  apply strictMono_nat_of_lt_succ
  rintro (_ | _ | _ | _ | n)
  · exact ha
  · exact hb
  · exact hc
  · exact hd
  · exact singSuccChain_strictMono (Nat.lt_succ_self (n + 3))

/-- Rank of a sum with three intermediate cardinal levels below the character. -/
def sumRank (p : ℕ) (ij : Fin 4 × Fin 4) :=
  denseRankNat8 ![0, p, ij.1.val, 5, 5, ij.2.val, 4, 5]

private theorem rank_realised {a b c : Cardinal.{0}} {p : ℕ}
    (hg : StrictMono (chain a b c)) (hp : chain a b c p = 𝔠) (ij : Fin 4 × Fin 4) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = sumRank p ij := by
  have lo (i : Fin 4) : ℵ₀ ≤ chain a b c i.val := hg.monotone (Nat.zero_le _)
  have hi (i : Fin 4) : chain a b c i.val ≤ bethOmega := hg.monotone i.isLt.le
  obtain ⟨X, t, hinf, ht, hv⟩ := exists_sum aleph0_le_bethOmega bethOmega_lt_pow_aleph0
    (lo ij.1) (lo ij.2) (hi ij.1) (hi ij.2)
  refine ⟨X, t, hinf, ht, ?_⟩
  have h8 : classicEightVec X = fun i ↦
      chain a b c ((![0, p, ij.1.val, 5, 5, ij.2.val, 4, 5] : Fin 8 → ℕ) i) := by
    ext i
    fin_cases i
    · rfl
    · exact hp.symm
    · exact congrFun hv 0
    · exact congrFun hv 1
    · exact congrFun hv 2
    · exact congrFun hv 3
    · exact congrFun hv 4
    · exact congrFun hv 5
  rw [h8, denseRank8_comp_strictMono hg]
  rfl

/-- Eleven singular-character profiles with no rank between ℵ₀ and the continuum. -/
def ranks : List Rank8 :=
  [(0, 0), (0, 1), (0, 2), (1, 0), (1, 1), (1, 2), (2, 0), (2, 1), (2, 2),
    (2, 3), (3, 2)].map (sumRank 1)

/-- All eleven profiles in the former singular-character group occur in ZFC. -/
theorem ranks_realised {r : Rank8} (hr : r ∈ ranks) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  obtain ⟨ij, _, rfl⟩ := List.mem_map.mp hr
  exact rank_realised (p := 1) (chain_strict (bethSeq_strictMono (by decide : 0 < 1))
    (bethSeq_strictMono (by decide : 1 < 2)) (bethSeq_strictMono (by decide : 2 < 3))
    (bethSeq_lt_bethOmega 3)) two_power_aleph0 ij

/-- One or two distinct ranks between ℵ₀ and the continuum. -/
def gaps : List Rank8 :=
  [(0, 1), (1, 0), (1, 1), (1, 2), (1, 3), (2, 1), (3, 1)].map (sumRank 2) ++
    [(1, 2), (2, 1)].map (sumRank 3)

/-- The nine profiles with a gap occur when the continuum is large. -/
theorem gaps_realised (h : aleph 6 < (𝔠 : Cardinal.{0}))
    {r : Rank8} (hr : r ∈ gaps) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  have hg := condChain_strictMono h
  rcases List.mem_append.mp hr with hr | hr
  · obtain ⟨ij, _, rfl⟩ := List.mem_map.mp hr
    exact rank_realised (p := 2) (chain_strict (hg (by decide : 0 < 1)) (hg (by decide : 1 < 7))
      (hg (by decide : 7 < 8)) (bethSeq_lt_bethOmega 2)) condChain_seven ij
  · obtain ⟨ij, _, rfl⟩ := List.mem_map.mp hr
    exact rank_realised (p := 3) (chain_strict (hg (by decide : 0 < 1)) (hg (by decide : 1 < 2))
      (hg (by decide : 2 < 7)) (bethSeq_lt_bethOmega 1)) condChain_seven ij

assert_standard_axioms exists_scheme
assert_standard_axioms exists_sum
assert_standard_axioms ranks_realised
assert_standard_axioms gaps_realised

end TopologyByExample.Cardinals.RankedCube

end
end _Consolidated_005
