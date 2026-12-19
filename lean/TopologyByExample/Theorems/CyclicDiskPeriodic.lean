/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CyclicDiskSigns
import all TopologyByExample.Theorems.CyclicDiskBounds
import all TopologyByExample.Theorems.CyclicDisk

/-!
# The cyclic resolution on a subproduct of disks

Pin every moving factor at an equivariantly chosen vertex. On the remaining
factors, the cyclic subgroup acts by faithful rotations. Below the unique
top cell this makes the cyclic resolution exact on each chain group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Function

namespace TopologyByExample.CWComplexes.CyclicChains.Disk

open Cell

variable {G I H : Type*} [Group G] [MulAction G I] [CommGroup H]

/-- The fixed and moving factors of the action restricted to a cyclic subgroup. -/
structure FixedData (G I H : Type*) [Group G] [MulAction G I] [CommGroup H] where
  /-- Inclusion of the cyclic group. -/
  inc : H →* G
  /-- A generator. -/
  gen : H
  /-- The chosen element generates the cyclic group. -/
  powers : ∀ h, h ∈ Submonoid.powers gen
  /-- Rotation of the factors under the ambient group. -/
  rot : Rotation G I H
  /-- Coordinates fixed by the cyclic group. -/
  J : Finset I
  /-- Prescribed vertices. -/
  base : I → H
  /-- Indices in `J` stay fixed. -/
  fixed : ∀ i ∈ J, ∀ h, inc h • i = i
  /-- Faithfulness of the rotations in these factors. -/
  free : ∀ i ∈ J, ∀ h, rot.val (inc h) i = 1 → h = 1
  /-- The prescribed vertices match up outside of `J`. -/
  match_base : ∀ i ∉ J, ∀ h, rot.val (inc h) i * base i = base (inc h • i)

namespace FixedData

variable (T : FixedData G I H) [Fintype I] [LinearOrder I] [Fintype H]

/-- The top degree in the subproduct. -/
abbrev top := T.J.card * 2

/-- The degree-`n` submodule supported in the subproduct. -/
abbrev sub (n : ℕ) := part T.base T.J n

/-- The degree-`n` submodule without restrictions on vertices. -/
abbrev full (n : ℕ) := part T.base Finset.univ n

/-- Alternating the generator difference and the cyclic norm. -/
def delta (n : ℕ) : Module.End ℤ (Vec (I → Cell H)) :=
  if Even n then T.rot.action (T.inc T.gen) - LinearMap.id
  else ∑ h : H, T.rot.action (T.inc h)

/-- The cyclic differentials repeat after two steps. -/
theorem delta_period (n : ℕ) : T.delta (n + 2) = T.delta n := by
  simp [delta, Nat.even_add]

/-- Consecutive cyclic differentials compose to zero. -/
theorem delta_delta (n : ℕ) (z : Vec (I → Cell H)) :
    T.delta n (T.delta (n + 1) z) = 0 := by
  by_cases h : Even n
  · simp only [delta, Nat.even_add_one, h, not_true_eq_false, ↓reduceIte,
      LinearMap.sub_apply, LinearMap.id_apply, LinearMap.sum_apply, map_sum,
      ← T.rot.action_mul, ← map_mul, Finset.sum_sub_distrib, sub_eq_zero]
    exact Equiv.sum_comp (Equiv.mulLeft T.gen) (fun h ↦ T.rot.action (T.inc h) z)
  simp only [delta, Nat.even_add_one, h, not_false_eq_true, ↓reduceIte,
    LinearMap.sub_apply, LinearMap.id_apply, LinearMap.sum_apply, map_sub,
    ← T.rot.action_mul, ← map_mul, sub_eq_zero]
  exact Equiv.sum_comp (Equiv.mulRight T.gen) (fun h ↦ T.rot.action (T.inc h) z)

/-- The cyclic differentials commute with the tensor boundary. -/
theorem delta_boundary (n : ℕ) (z : Vec (I → Cell H)) :
    T.delta n (boundary T.gen z) = boundary T.gen (T.delta n z) := by
  unfold delta
  split <;> simp only [LinearMap.sub_apply, LinearMap.id_apply, LinearMap.sum_apply,
    T.rot.action_boundary, map_sub, map_sum]

/-- On counts the differentials act by zero or by the order of the cyclic group. -/
theorem count_delta (k n : ℕ) (z : Vec (I → Cell H)) :
    count k (T.delta n z) = if Even n then 0 else (Fintype.card H : ℤ) * count k z := by
  unfold delta
  split <;> simp [T.rot.count_action]

omit [Fintype I] [LinearOrder I] [Fintype H] in
private theorem pins (h : H) {x : I → Cell H} (hx : pinned T.base T.J x) :
    pinned T.base T.J (T.rot.act (T.inc h) x) := by
  intro i hi
  obtain ⟨j, hj⟩ := (MulAction.toPerm (T.inc h)).surjective i
  change T.inc h • j = i at hj
  subst i
  have hj : j ∉ T.J := fun h' ↦ hi (by rw [T.fixed j h' h]; exact h')
  rw [T.rot.act_smul, hx j hj, rotate, T.match_base j hj h]

omit [Fintype H] in
private theorem action_eq (h : H) {x : I → Cell H} (hx : pinned T.base T.J x) :
    T.rot.action (T.inc h) (η x) = η (T.rot.act (T.inc h) x) := by
  rw [T.rot.action_η, koszul_fixed, one_smul]
  intro i hi
  by_cases hj : i ∈ T.J
  · exact T.fixed i hj h
  simp [hx i hj, deg] at hi

omit [LinearOrder I] [Fintype H] in
/-- Subproduct chains are chains on the full product in the same degree. -/
theorem sub_full (n : ℕ) : T.sub n ≤ T.full n :=
  Finsupp.supported_mono (R := ℤ) fun _ hx ↦ ⟨hx.1, fun i hi ↦ (hi (Finset.mem_univ i)).elim⟩

/-- The cyclic differentials preserve each degree of the subproduct. -/
theorem delta_mem (j : ℕ) {n : ℕ} {z : Vec (I → Cell H)} (hz : z ∈ T.sub n) :
    T.delta j z ∈ T.sub n := by
  have hm (h : H) : T.rot.action (T.inc h) z ∈ T.sub n := by
    refine map_supp _ hz fun x hx ↦ ?_
    rw [T.action_eq h hx.2]
    exact η_mem ⟨(T.rot.grade_act _ _).trans hx.1, T.pins h hx.2⟩
  unfold delta
  split
  · exact (T.sub n).sub_mem (hm _) hz
  rw [LinearMap.sum_apply]
  exact (T.sub n).sum_mem fun h _ ↦ hm h

omit [LinearOrder I] [Fintype H] in
private theorem stabilizer {n : ℕ} (hn : n < T.top)
    (x : I → Cell H) (hx : grade x = n) (hb : pinned T.base T.J x)
    (h : H) (he : T.rot.act (T.inc h) x = x) : h = 1 := by
  have hne : ∃ i ∈ T.J, x i ≠ face := by
    by_contra! hno
    have hc : grade x = T.top := by
      rw [grade_of_pinned hb]
      calc
        _ = ∑ _i ∈ T.J, 2 := Finset.sum_congr rfl fun i hi ↦ by rw [hno i hi]; rfl
        _ = _ := by simp [top]
    exact hn.ne (hx.symm.trans hc)
  obtain ⟨i, hi, hx⟩ := hne
  have he' := T.rot.act_smul (T.inc h) x i
  rw [he, T.fixed i hi h] at he'
  apply T.free i hi h
  cases heq : x i with
  | vertex _ => simpa [heq, rotate] using he'
  | edge _ => simpa [heq, rotate] using he'
  | face => exact (hx heq).elim

private theorem free_exact {B : Type*} [MulAction H B] [IsCancelSMul H B]
    {g : H} (hg : ∀ h : H, h ∈ Submonoid.powers g) (j : ℕ) (v : Vec B)
    (hv : alt g j v = 0) : ∃ w, alt g (j + 1) w = v := by
  let q : B → MulAction.orbitRel.Quotient H B := Quotient.mk _
  have hq (a b : B) : q a = q b ↔ ∃ h : H, h • b = a := Quotient.eq
  have hs : Surjective q := Quotient.mk_surjective
  unfold alt at *
  by_cases he : Even j
  · rw [ite_eq_left he] at hv
    rw [ite_eq_right (mt Nat.even_add_one.mp (not_not.mpr he))]
    exact ker_diff hg q hq hs hv
  rw [ite_eq_right he] at hv
  rw [ite_eq_left (Nat.even_add_one.mpr he)]
  have hm := project_norm q hq v
  rw [hv, map_zero, ← smul_zero (Fintype.card H)] at hm
  exact ker_project hg q hq hs (nsmul_right_injective Fintype.card_ne_zero hm.symm)

/-- Exactness of the alternating operators below the top degree. -/
theorem delta_exact (j : ℕ) {n : ℕ} (hn : n < T.top) (z : Vec (I → Cell H))
    (hz : z ∈ T.sub n) (hc : T.delta j z = 0) :
    ∃ w ∈ T.sub n, T.delta (j + 1) w = z := by
  let B := {x : I → Cell H // grade x = n ∧ pinned T.base T.J x}
  let P := project (Subtype.val : B → I → Cell H)
  let : MulAction H B := {
    smul h x := ⟨T.rot.act (T.inc h) x.val, (T.rot.grade_act _ _).trans x.property.1,
      T.pins h x.property.2⟩
    one_smul x := Subtype.ext (by
      change T.rot.act (T.inc 1) x.val = x.val
      rw [map_one, T.rot.act_one])
    mul_smul h k x := Subtype.ext (by
      change T.rot.act (T.inc (h * k)) x.val = _
      rw [map_mul, T.rot.act_mul]; rfl) }
  have : IsCancelSMul H B := isCancelSMul_iff_eq_one_of_smul_eq.mpr
    fun h x he ↦ T.stabilizer hn x.val x.property.1 x.property.2 h (congrArg Subtype.val he)
  have hmem (v : Vec B) : P v ∈ T.sub n := by
    induction v using vec_induction with
    | zero => simp
    | add _ _ ha hb => rw [map_add]; exact (T.sub n).add_mem ha hb
    | smul r _ ha => rw [map_smul]; exact (T.sub n).smul_mem r ha
    | single b => unfold P; rw [project_η]; exact η_mem b.property
  have hs : z ∈ LinearMap.range P := by
    refine supp_induction (Q := fun z ↦ z ∈ LinearMap.range P) hz
      (Submodule.zero_mem _) (fun _ _ hx hy ↦ Submodule.add_mem _ hx hy)
      (fun r _ hx ↦ Submodule.smul_mem _ r hx) ?_
    exact fun x hx ↦ ⟨η (⟨x, hx⟩ : B), project_η _ _⟩
  have he (h : H) (v : Vec B) : P (translate h v) = T.rot.action (T.inc h) (P v) := by
    induction v using vec_induction with
    | zero => simp
    | add _ _ ha hb => simp only [map_add, ha, hb]
    | smul _ _ ha => simp only [map_smul, ha]
    | single b =>
      have ht : translate h (η b) = η (h • b) := project_η _ _
      unfold P
      rw [ht, project_η, project_η, T.action_eq h b.property.2]
      rfl
  have hδ (k : ℕ) (v : Vec B) : P (alt T.gen k v) = T.delta k (P v) := by
    unfold alt delta
    split <;> simp only [diff, norm, LinearMap.sub_apply, LinearMap.id_apply,
      LinearMap.sum_apply, map_sub, map_sum, he]
  obtain ⟨v, rfl⟩ := hs
  have hP : Injective P := Finsupp.mapDomain_injective Subtype.val_injective
  obtain ⟨w, hw⟩ := free_exact T.powers j v (hP (by rw [hδ, hc, map_zero]))
  exact ⟨P w, hmem w, by rw [← hδ, hw]⟩

/-- The cyclic differentials preserve each degree of the full product. -/
theorem delta_mem_full (j : ℕ) {n : ℕ} {z : Vec (I → Cell H)} (hz : z ∈ T.full n) :
    T.delta j z ∈ T.full n := by
  unfold delta
  split
  · exact (T.full n).sub_mem (T.rot.action_mem _ hz) hz
  rw [LinearMap.sum_apply]
  exact (T.full n).sum_mem fun _ _ ↦ T.rot.action_mem _ hz

/-- A chain compared with a periodic chain in the fixed subproduct.
The latter cannot be a boundary plus the prescribed alternating term. -/
def Witness (j : ℕ) (z : Vec (I → Cell H)) : Prop :=
  ∃ b ∈ T.sub j, boundary T.gen (T.delta j b) = 0 ∧ count 0 (T.delta j b) = 0 ∧
    (∀ u ∈ T.sub (j + 1), ∀ v ∈ T.sub j, b ≠ boundary T.gen u + T.delta (j + 1) v) ∧
    ∃ u ∈ T.full (j + 1), ∃ v ∈ T.full j, z = b + boundary T.gen u + T.delta (j + 1) v

/-- Every zero-chain of augmentation one has a witness. -/
theorem witness_zero [Nontrivial H] {z : Vec (I → Cell H)} (hz : z ∈ T.full 0)
    (ha : count 0 z = 1) : T.Witness 0 z := by
  let b := η (vertex ∘ T.base)
  have hb : b ∈ T.sub 0 := vertex_mem _ _
  have h1 : count 0 b = 1 := count_vertex _
  obtain ⟨u, hu, hd⟩ := fill_cycle T.powers ((T.full 0).sub_mem hz (T.sub_full _ hb))
    (by rw [map_sub, boundary_zero _ hz, boundary_zero _ hb, sub_zero])
    (by rw [map_sub, ha, h1, sub_self])
  refine ⟨b, hb, boundary_zero _ (T.delta_mem _ hb), by simp [T.count_delta], ?_,
    u, hu, 0, (T.full 0).zero_mem, by rw [map_zero, hd, add_zero, add_sub_cancel]⟩
  intro w _ v _ he
  have h := congrArg (count 0) he
  rw [h1, map_add, count_boundary, zero_add, T.count_delta, ite_eq_right (by decide)] at h
  have hd : (Fintype.card H : ℤ) ∣ 1 := ⟨_, h⟩
  have hn : Fintype.card H ∣ 1 := Int.natCast_dvd_natCast.mp (by simpa using hd)
  exact (Fintype.one_lt_card (α := H)).ne' (Nat.eq_one_of_dvd_one hn)

/-- Lift the witness one step along a periodic chain relation. -/
theorem witness_succ {j : ℕ} (hj : j < T.top) {z y : Vec (I → Cell H)}
    (hw : T.Witness j z) (hy : y ∈ T.full (j + 1)) (hd : boundary T.gen y = T.delta j z) :
    T.Witness (j + 1) y := by
  obtain ⟨b, hb, hc, ha, hx, u, hu, v, hv, he⟩ := hw
  obtain ⟨c, hcm, hcb⟩ := fill_cycle T.powers (T.delta_mem j hb) hc ha
  refine ⟨c, hcm, ?_, count_zero (T.delta_mem _ hcm), ?_, ?_⟩
  · rw [← T.delta_boundary, hcb, ← T.delta_period j, T.delta_delta]
  · intro s hs t ht h
    have hk : T.delta j (b - boundary T.gen t) = 0 := by
      rw [map_sub, ← hcb, h, map_add, boundary_boundary, zero_add, T.delta_period,
        T.delta_boundary, sub_self]
    obtain ⟨w, hw, hdw⟩ := T.delta_exact j hj _
      ((T.sub j).sub_mem hb (boundary_mem T.gen ht)) hk
    exact hx t ht w hw (by rw [hdw, add_sub_cancel])
  have hm := (T.full (j + 1)).sub_mem
    ((T.full (j + 1)).sub_mem hy (T.sub_full _ hcm)) (T.delta_mem_full j hu)
  have hzero : boundary T.gen (y - c - T.delta j u) = 0 := by
    rw [map_sub, map_sub, hd, he, map_add, map_add, T.delta_delta, add_zero,
      T.delta_boundary, hcb]
    abel
  obtain ⟨w, hw, hdw⟩ := fill_cycle T.powers hm hzero (count_zero hm)
  exact ⟨w, hw, u, hu, by rw [hdw, T.delta_period]; abel⟩

omit [Fintype H] [Fintype I] in
private theorem summit_fixed (h : H) :
    T.rot.act (T.inc h) (summit T.base T.J) = summit T.base T.J := by
  have hp : pinned T.base T.J (summit T.base T.J) :=
    fun i hi ↦ by simp [summit, hi]
  funext i
  by_cases hi : i ∈ T.J
  · have he := T.rot.act_smul (T.inc h) (summit T.base T.J) i
    rw [T.fixed i hi h] at he
    rw [he]
    simp [summit, hi, rotate]
  exact (T.pins h hp i hi).trans (hp i hi).symm

/-- A periodic chain in the top degree evaluates nontrivially modulo the
order of the cyclic subgroup. -/
theorem witness_not_dvd {z : Vec (I → Cell H)} (hw : T.Witness T.top z) :
    ¬ (Fintype.card H : ℤ) ∣ count T.top z := by
  obtain ⟨b, hb, _, _, hx, u, _, v, _, he⟩ := hw
  have hodd : ¬Even (T.top + 1) := by simp [top, Nat.even_add_one]
  rw [he, map_add, map_add, count_boundary, add_zero, T.count_delta, ite_eq_right hodd]
  intro hd
  obtain ⟨m, hm⟩ := (dvd_add_left (dvd_mul_right _ _)).mp hd
  let a := η (summit T.base T.J)
  have hp : pinned T.base T.J (summit T.base T.J) := fun i hi ↦ by simp [summit, hi]
  have ha : a ∈ T.sub T.top := η_mem ⟨grade_summit _ _, hp⟩
  refine hx 0 (Submodule.zero_mem _) (m • a) (Submodule.smul_mem _ _ ha) ?_
  have hact (h : H) : T.rot.action (T.inc h) a = a := by
    unfold a
    rw [T.action_eq h hp, T.summit_fixed h]
  rw [map_zero, zero_add, delta, ite_eq_right hodd, LinearMap.sum_apply]
  simp only [map_smul, hact, Finset.sum_const, Finset.card_univ]
  exact (top_chain hb).trans (by rw [hm, mul_smul, natCast_zsmul])

end FixedData

end TopologyByExample.CWComplexes.CyclicChains.Disk
