/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureBorelStep.Step
public import TopologyByExample.Forcing.CaptureBranch.Chain
public import TopologyByExample.Forcing.CaptureIteration.Built
public import TopologyByExample.Forcing.CaptureIteration.Successor
public import TopologyByExample.Forcing.CaptureIteration.Row

/-!
# Case 2 Borel-cone rows inside a wide iteration

We integrate a Case 2 forcing step `C_l ↾ B` (`restrictBelow` on positive
Borel sets of arity `l` below a positive Borel cone `B`) directly into
`CaptureIteration.Plan M.carrier true`, mirroring `CaptureBranch/Link.lean`,
`CaptureBranch/Dense.lean`, `CaptureBranch/Successor.lean`, and
`CaptureBranch/Chain.lean`:

1. `BorelConeName P X l B`: a `P`-name for a positive Borel cone `B` of
   arity `l` over a ccc prefix `P` preserving `TraceCCC`.
2. `BorelTable P X l B T`: a ground table indexing `P`-names for positive
   Borel subsets of `B` by `entries M.carrier true = ℵ₁ × ℵ₁`, with every
   actual condition realized at every guide index and finite intersections
   closed within each guide (giving `C.Law f j` via `Iter.law_of_table`).
3. `Link I X l B T`: asserts that the row at `j` is the comparison table
   of `T`.
4. `Link.dense`, `Link.generic`, `Link.extension`, `Link.assemble_generic`,
   `Link.assemble_extension`, `Link.ccc`: quotient equivalence, generic
   assembly, and `HasCCC` preservation across a Case 2 step.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBorelStep

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureTheta
open CaptureIteration CaptureIteration.Plan CapturePatterns
open RandomGuess (checks checks_mem mem_checks)

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {C : Plan M.carrier true}
  {G H K : Set ZFSet.{u}}
  {i j k f p q r e e' n ξ η l X B T E F Y : ZFSet.{u}}

/-- A ground `P`-name for a positive Borel cone `B` of finite arity `l` over
a ccc prefix `P` that preserves `TraceCCC`. -/
structure BorelConeName (P : ForcingPoset M.carrier) (X l B : ZFSet.{u}) : Prop where
  /-- The top condition of `P` is the empty set. -/
  top : P.one = ∅
  /-- The vertex set belongs to the ground model. -/
  hx : X ∈ M.carrier
  /-- The arity is a finite ordinal. -/
  hl : l ∈ ZFSet.omega
  /-- The cone name is a valid `P`-name. -/
  bName : Name P B
  /-- The prefix forcing has the countable chain condition. -/
  ccc : HasCCC M.carrier P
  /-- The cone is positive and Borel in every generic extension. -/
  pos : ∀ G, ∀ hg : IsGeneric P G, val G B ∈ positives (M.extend _ hg).carrier X l
  /-- Every generic extension satisfies `TraceCCC`. -/
  traceCCC : ∀ G, ∀ hg : IsGeneric P G, TraceCCC (M.extend _ hg).carrier X

namespace BorelConeName

variable (hc : BorelConeName P X l B)

/-- The restricted Borel forcing `C_l ↾ B` in the extension by `G`. -/
def poset (hg : IsGeneric P G) : ForcingPoset (M.extend _ hg).carrier :=
  restrictBelow (V := (M.extend _ hg).carrier)
    (show X ∈ (M.extend _ hg).carrier from subset_genericExtension _ hg.one_mem hc.hx)
    (show l ∈ (M.extend _ hg).carrier from
      subset_genericExtension _ hg.one_mem (trans omega_mem hc.hl))
    (hc.pos G hg)

/-- `C_l ↾ B` is ccc in every generic extension. -/
theorem poset_ccc (hg : IsGeneric P G) : HasCCC (M.extend _ hg).carrier (hc.poset hg) := by
  have hsub : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension P hg.one_mem
  have hp : Positive (M.extend _ hg).carrier X l (tuples (M.extend _ hg).carrier X l) :=
    positive_mono (mem_positives.mp (hc.pos G hg)).2
      (borel_sub (hsub hc.hx) (hsub (trans omega_mem hc.hl)) (mem_positives.mp (hc.pos G hg)).1)
  have hccc : HasCCC (M.extend _ hg).carrier
      (positiveOrder (V := (M.extend _ hg).carrier)
        (hsub hc.hx) (hsub (trans omega_mem hc.hl)) hp) :=
    positiveOrder_ccc (V := (M.extend _ hg).carrier) (hsub hc.hx) hc.hl hp (hc.traceCCC G hg)
  exact restrictBelow_ccc_of_positiveOrder (M := M.extend _ hg) hccc

/-- Order in `C_l ↾ B` is set inclusion between positive Borel subsets of `B`. -/
theorem poset_le (hg : IsGeneric P G) {A₁ A₂ : ZFSet.{u}} :
    (hc.poset hg).Le A₁ A₂ ↔
      A₁ ∈ (hc.poset hg).P ∧ A₂ ∈ (hc.poset hg).P ∧ A₁ ⊆ A₂ := by
  unfold poset
  rw [restrictBelow_le, mem_restrictBelow, mem_restrictBelow]
  tauto

/-- The top condition of `C_l ↾ B` is `val G B`. -/
theorem poset_one (hg : IsGeneric P G) : (hc.poset hg).one = val G B := rfl

end BorelConeName

/-- A ground table of `P`-names for positive Borel subsets of `B` indexed by
`entries M.carrier true = ℵ₁ × ℵ₁`, with every actual condition realized and
finite intersections closed inside each guide. -/
structure BorelTable (P : ForcingPoset M.carrier) (X l B T : ZFSet.{u}) : Prop where
  /-- The underlying positive Borel cone name. -/
  cone : BorelConeName P X l B
  /-- The table belongs to the ground model. -/
  mem : T ∈ M.carrier
  /-- The table is a function on `entries M.carrier true`. -/
  func : IsFunction T
  /-- Every entry maps to a `P`-name inside the check pool on `tuples M.carrier X l`. -/
  in_checks : ∀ ⦃e⦄, e ∈ entries M.carrier true →
    apply T e ∈ powersetIn M.carrier
      (ZFSet.prod (checks ∅ (tuples M.carrier X l)) P.P)
  /-- Every entry maps to a valid `P`-name. -/
  name : ∀ ⦃e⦄, e ∈ entries M.carrier true → Name P (apply T e)
  /-- Every entry evaluates to a condition in `C_l ↾ B`. -/
  cond : ∀ G, ∀ hg : IsGeneric P G, ∀ ⦃e⦄, e ∈ entries M.carrier true →
    val G (apply T e) ∈ (cone.poset hg).P
  /-- Every actual condition of `C_l ↾ B` is realized in the table. -/
  entry : ∀ G, ∀ hg : IsGeneric P G, ∀ A ∈ (cone.poset hg).P,
    ∃ e ∈ entries M.carrier true, val G (apply T e) = A
  /-- Finite intersections stay represented at each guide index (for `C.Law f j`). -/
  meet : ∀ ⦃n ξ η⦄, n ∈ letters M.carrier true →
    ξ ∈ aleph1In M.carrier → η ∈ aleph1In M.carrier →
    ∃ ζ ∈ aleph1In M.carrier, ∀ G, IsGeneric P G →
      val G (apply T (ZFSet.pair n ζ)) =
        val G (apply T (ZFSet.pair n ξ)) ∩ val G (apply T (ZFSet.pair n η))

namespace BorelTable

variable {P : ForcingPoset M.carrier} (tbl : BorelTable P X l B T)
include tbl

/-- Evaluate a comparison triple of `T` in the prefix forcing. -/
theorem row_iff (hp : p ∈ P.P) (he : e ∈ entries M.carrier true)
    (he' : e' ∈ entries M.carrier true) :
    ZFSet.pair p (ZFSet.pair e e') ∈ row M.carrier P.P P.le T true ↔
      ∀ G, IsGeneric P G → p ∈ G → val G (apply T e) ⊆ val G (apply T e') :=
  (pair_mem_row hp he he').trans (sub_iff (tbl.name he) (tbl.name he') hp)

/-- Inclusion of two evaluated entries is reflected at some prefix condition. -/
theorem row_truth (hg : IsGeneric P G) (he : e ∈ entries M.carrier true)
    (he' : e' ∈ entries M.carrier true) :
    val G (apply T e) ⊆ val G (apply T e') ↔
      ∃ p ∈ G, ZFSet.pair p (ZFSet.pair e e') ∈ row M.carrier P.P P.le T true :=
  (sub_truth (tbl.name he) (tbl.name he') hg).trans
    (exists_congr fun _ ↦ and_congr_right fun hp ↦
      (pair_mem_row (hg.subset hp) he he').symm)

end BorelTable

/-- The iteration row at coordinate `j` is the comparison table of a Case 2
`C_l ↾ B` Borel table. -/
structure Link (I : C.Iter f (insert j j)) (X l B T : ZFSet.{u}) : Prop where
  /-- The table of positive Borel subset names. -/
  table : BorelTable I.prev.poset X l B T
  /-- The row at `j` is computed from `T`. -/
  eq : apply f j = row M.carrier I.prev.poset.P I.prev.poset.le T true

/-- Read the last Borel condition, defaulting to the full cone `val G B` when
coordinate `j` is absent from `dom p`. -/
def lastSet (G : Set ZFSet.{u}) (B T j p : ZFSet.{u}) : ZFSet.{u} := by
  classical
  exact if j ∈ dom p then val G (apply T (apply p j)) else val G B

/-- Reading a supported coordinate. -/
theorem lastSet_of_mem (h : j ∈ dom p) :
    lastSet G B T j p = val G (apply T (apply p j)) := by rw [lastSet, ite_eq_left h]

/-- Reading an absent coordinate. -/
theorem lastSet_of_notMem (h : j ∉ dom p) :
    lastSet G B T j p = val G B := by rw [lastSet, ite_eq_right h]

/-- Reading an explicitly pushed last entry. -/
theorem lastSet_push (hp : C.Valid j p) (hj : j ∈ C.κ) (he : e ∈ entries M.carrier true) :
    lastSet G B T j (push j p e) = val G (apply T e) := by
  rw [lastSet_of_mem push_dom, push_apply hp hj he]

/-- Membership test for a check-pool name using the internal generic filter. -/
private theorem mem_val_checks {P : ForcingPoset M.carrier} (ho : P.one = ∅)
    (hg : IsGeneric P G) {D a x : ZFSet.{u}} (hD : D ∈ M.carrier)
    (ha : a ∈ powersetIn M.carrier (ZFSet.prod (checks ∅ D) P.P)) :
    x ∈ val G a ↔ ∃ u ∈ genericSet P G, ZFSet.pair (check ∅ x) u ∈ a := by
  have h0 : (∅ : ZFSet.{u}) ∈ G := ho ▸ hg.one_mem
  have hs := ((mem_powersetIn (prod_mem (checks_mem (empty_mem M.carrier) hD) P.P_mem)).mp ha).2
  constructor
  · intro h
    obtain ⟨c, u, hu, hug, he⟩ := Forcing.mem_val.mp h
    obtain ⟨t, -, rfl⟩ := mem_checks.mp (ZFSet.pair_mem_prod.mp (hs hu)).1
    rw [val_check h0] at he
    exact ⟨_, (mem_genericSet hg.subset).mpr hug, he ▸ hu⟩
  rintro ⟨u, hug, hu⟩
  exact Forcing.mem_val.mpr ⟨_, _, hu, (mem_genericSet hg.subset).mp hug, val_check h0 x⟩

namespace Link

variable {I : C.Iter f (insert j j)} (L : Link I X l B T)
include L

/-- A Case 2 Borel row satisfies the local iteration laws. -/
theorem law : C.Law f j :=
  Iter.law_of_table I.prev L.eq (fun _ he ↦ L.table.name he)
    (fun _ _ _ hn hξ hη ↦ L.table.meet hn hξ hη)

/-- Every valid condition maps to a condition in `C_l ↾ B`. -/
theorem lastSet_mem (hg : IsGeneric I.prev.poset G) (hp : C.Valid (insert j j) p) :
    lastSet G B T j p ∈ (L.table.cone.poset hg).P := by
  by_cases h : j ∈ dom p
  · rw [lastSet_of_mem h]
    exact L.table.cond G hg (hp.entry h)
  rw [lastSet_of_notMem h]
  exact (L.table.cone.poset hg).one_mem_P

/-- A comparison in the row implies inclusion of evaluated Borel sets. -/
theorem test_of_mem (hg : IsGeneric I.prev.poset G) (hp : p ∈ G)
    (he : e ∈ entries M.carrier true) (he' : e' ∈ entries M.carrier true)
    (h : CaptureIteration.Test f j p e e') : val G (apply T e) ⊆ val G (apply T e') := by
  rw [CaptureIteration.Test, L.eq] at h
  exact (L.table.row_iff (hg.subset hp) he he').mp h G hg hp

/-- Inclusion of evaluated Borel sets is witnessed by a comparison in the row. -/
theorem exists_test (hg : IsGeneric I.prev.poset G) (he : e ∈ entries M.carrier true)
    (he' : e' ∈ entries M.carrier true) (h : val G (apply T e) ⊆ val G (apply T e')) :
    ∃ p ∈ G, CaptureIteration.Test f j p e e' := by
  obtain ⟨p, hp, ht⟩ := (L.table.row_truth hg he he').mp h
  exact ⟨p, hp, by rw [CaptureIteration.Test, L.eq]; exact ht⟩

/-- The map from the quotient to `C_l ↾ B` is order-preserving. -/
theorem mono (hg : IsGeneric I.prev.poset G) (h : (I.quotient I.prev hg).Le p q) :
    (L.table.cone.poset hg).Le (lastSet G B T j p) (lastSet G B T j q) := by
  obtain ⟨hp, hq, hl⟩ := (I.quotient_le I.prev hg).mp h
  obtain ⟨hp, hp'⟩ := (I.mem_quotient I.prev hg).mp hp
  have hq := ((I.mem_quotient I.prev hg).mp hq).1
  refine (L.table.cone.poset_le hg).mpr ⟨L.lastSet_mem hg hp, L.lastSet_mem hg hq, ?_⟩
  by_cases hj : j ∈ dom q
  · obtain ⟨hj', ht⟩ := ((I.last_iff hp hq).mp hl).2 hj
    rw [lastSet_of_mem hj', lastSet_of_mem hj]
    exact L.test_of_mem hg hp' (hp.entry hj') (hq.entry hj) ht
  rw [lastSet_of_notMem hj]
  exact (mem_restrictBelow.mp (L.lastSet_mem hg hp)).2

/-- The graph of `lastSet` is definable in the prefix extension. -/
theorem graph (hg : IsGeneric I.prev.poset G) : Definable2 (M.extend _ hg).carrier
    (fun p A ↦ p ∈ (I.quotient I.prev hg).P ∧ A = lastSet G B T j p) := by
  let V := (M.extend _ hg).carrier
  have h : M.carrier ⊆ V := subset_genericExtension _ hg.one_mem
  have hP := (I.quotient I.prev hg).P_mem
  have hF : genericSet I.prev.poset G ∈ V := genericSet_mem_genericExtension _ hg.toIsFilter
  have hj := h I.prev.mem
  have hT := h L.table.mem
  have hB : val G B ∈ V := L.table.cone.bName.value hg
  have hck : Definable2 V (fun y x ↦ y = check ∅ x) :=
    ((definable2_check (M := V) (empty_mem V)).reindex
      (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  have hcm : ∀ x ∈ V, check ∅ x ∈ V := fun _ hx ↦ check_mem (empty_mem _) hx
  have hd : Definable2 V (fun p A ↦ p ∈ (I.quotient I.prev hg).P ∧
      (j ∉ dom p → A = val G B) ∧
      (j ∈ dom p → ∀ x ∈ V, x ∈ A ↔ ∃ u ∈ genericSet I.prev.poset G,
        ZFSet.pair (check ∅ x) u ∈ apply T (apply p j))) := by
    zfdef [hck, hcm, apply_def (V := V), apply_internal (V := V)]
  refine hd.of_iff fun ρ hρ ↦ and_congr_right fun hp ↦ ?_
  have hD := tuples_mem _ L.table.cone.hx _ (trans omega_mem L.table.cone.hl)
  by_cases hmem : j ∈ dom (ρ 0)
  · have hp' := ((I.mem_quotient I.prev hg).mp hp).1
    have hv := (L.table.name (hp'.entry hmem)).value hg
    rw [lastSet_of_mem hmem, internal_ext (hρ 1) hv]
    simp only [hmem, not_true_eq_false, IsEmpty.forall_iff, true_and, forall_const]
    exact forall₂_congr fun x _ ↦ iff_congr Iff.rfl
      (mem_val_checks L.table.cone.top hg hD (L.table.in_checks (hp'.entry hmem))).symm
  · rw [lastSet_of_notMem hmem]
    simp only [hmem, not_false_eq_true, forall_const, IsEmpty.forall_iff, and_true]

/-- An entry denoting a subset gives a refinement after strengthening the
prefix inside `G`. -/
theorem push_refines (hg : IsGeneric I.prev.poset G) (hp : p ∈ (I.quotient I.prev hg).P)
    (he : e ∈ entries M.carrier true) (ht : val G (apply T e) ⊆ lastSet G B T j p) :
    ∃ u ∈ G, I.poset.Le (push j u e) p := by
  obtain ⟨hp', hpg⟩ := (I.mem_quotient I.prev hg).mp hp
  by_cases hj : j ∈ dom p
  · rw [lastSet_of_mem hj] at ht
    obtain ⟨v, hv, htv⟩ := L.exists_test hg he (hp'.entry hj) ht
    obtain ⟨u, hu, huv, hup⟩ := hg.directed hv hpg
    have hu' := I.prev.mem_iff.mp (hg.subset hu)
    obtain ⟨-, hv', he'⟩ := I.prev.le_iff.mp huv
    exact ⟨u, hu, (I.push_iff hu' he hp').mpr ⟨hup, fun _ ↦
      (I.laws j (ZFSet.mem_insert _ _)).mono hu' hv' he' he (hp'.entry hj) htv⟩⟩
  exact ⟨_, hpg, (I.push_iff (hp'.cut I.prev.mem) he hp').mpr
    ⟨.refl (hg.subset hpg), fun h ↦ (hj h).elim⟩⟩

/-- Two refinements are realized simultaneously by a single tagged entry. -/
theorem push_common (hg : IsGeneric I.prev.poset G) (hp : p ∈ (I.quotient I.prev hg).P)
    (hq : q ∈ (I.quotient I.prev hg).P) (he : e ∈ entries M.carrier true)
    (htp : val G (apply T e) ⊆ lastSet G B T j p)
    (htq : val G (apply T e) ⊆ lastSet G B T j q) :
    ∃ u ∈ G, I.poset.Le (push j u e) p ∧ I.poset.Le (push j u e) q := by
  obtain ⟨u, hu, hup⟩ := L.push_refines hg hp he htp
  obtain ⟨v, hv, hvq⟩ := L.push_refines hg hq he htq
  obtain ⟨w, hw, hwu, hwv⟩ := hg.directed hu hv
  exact ⟨w, hw, I.poset.le_trans (I.push_mono hwu he) hup,
    I.poset.le_trans (I.push_mono hwv he) hvq⟩

/-- Reading the last Borel condition defines a dense map from the quotient
onto `C_l ↾ B`, lifting common lower bounds. -/
theorem dense (hg : IsGeneric I.prev.poset G) :
    DenseMap (I.quotient I.prev hg) (L.table.cone.poset hg) (lastSet G B T j) := by
  refine ⟨L.graph hg, fun _ hp ↦ L.lastSet_mem hg ((I.mem_quotient I.prev hg).mp hp).1,
    ?_, fun _ _ ↦ L.mono hg, ?_⟩
  · intro A hA
    obtain ⟨e, he, ht⟩ := L.table.entry G hg A hA
    have h0 := I.prev.mem_iff.mp I.prev.poset.one_mem_P
    exact ⟨_, Plan.Link.push_mem (I := I) hg hg.one_mem he,
      (lastSet_push h0 I.last_mem he).trans ht⟩
  intro p q A hp hq htp htq
  obtain ⟨e, he, hte⟩ := L.table.entry G hg A htp.mem_left
  obtain ⟨u, hu, hup, huq⟩ := L.push_common hg hp hq he
    (hte.symm ▸ ((L.table.cone.poset_le hg).mp htp).2.2)
    (hte.symm ▸ ((L.table.cone.poset_le hg).mp htq).2.2)
  have hur := Plan.Link.push_mem (I := I) hg hu he
  exact ⟨_, (I.quotient_le I.prev hg).mpr ⟨hur, hp, hup⟩,
    (I.quotient_le I.prev hg).mpr ⟨hur, hq, huq⟩,
    (lastSet_push (I.prev.mem_iff.mp (hg.subset hu)) I.last_mem he).trans hte⟩

/-- The filter of Borel conditions induced by a successor generic. -/
def filter (hh : IsGeneric I.poset H) : Set ZFSet.{u} :=
  (L.dense (I.prev_generic hh)).image H

/-- The induced filter is generic for `C_l ↾ B` over the prefix extension. -/
theorem generic (hh : IsGeneric I.poset H) :
    IsGeneric (L.table.cone.poset (I.prev_generic hh)) (L.filter hh) :=
  (L.dense (I.prev_generic hh)).image_generic (I.quotient_generic I.prev (sub_succ j) hh)

/-- The successor extension coincides with forcing `C_l ↾ B` over the prefix extension. -/
theorem extension (hh : IsGeneric I.poset H) :
    (M.extend _ hh).carrier =
      ((M.extend _ (I.prev_generic hh)).extend _ (L.generic hh)).carrier :=
  (I.quotient_extension I.prev (sub_succ j) hh).trans
    ((L.dense (I.prev_generic hh)).extension (I.quotient_generic I.prev (sub_succ j) hh))

/-- Assemble a successor generic from a prefix generic and a `C_l ↾ B`-generic. -/
def assemble (hg : IsGeneric I.prev.poset G) (K : Set ZFSet.{u}) : Set ZFSet.{u} :=
  (L.dense hg).inverse K

/-- The assembled filter is generic for the successor iteration. -/
theorem assemble_generic (hg : IsGeneric I.prev.poset G)
    (hk : IsGeneric (L.table.cone.poset hg) K) :
    IsGeneric I.poset (L.assemble hg K) :=
  I.from_quotient I.prev (sub_succ j) hg ((L.dense hg).inverse_generic hk)

/-- Projecting the assembled filter recovers the prefix generic. -/
theorem project_assemble (hg : IsGeneric I.prev.poset G)
    (hk : IsGeneric (L.table.cone.poset hg) K) :
    C.project j (L.assemble hg K) = G :=
  I.project_from_quotient I.prev (sub_succ j) hg ((L.dense hg).inverse_generic hk)

/-- Membership in the assembled filter. -/
theorem mem_assemble (hg : IsGeneric I.prev.poset G) :
    p ∈ L.assemble hg K ↔ C.Valid (insert j j) p ∧ restrict p j ∈ G ∧
      lastSet G B T j p ∈ K := by
  change p ∈ (I.quotient I.prev hg).P ∧ _ ↔ _
  rw [I.mem_quotient I.prev hg, and_assoc]

/-- Extracting the Borel filter from the assembled generic recovers `K`. -/
theorem filter_assemble (hg : IsGeneric I.prev.poset G)
    (hk : IsGeneric (L.table.cone.poset hg) K) :
    L.filter (L.assemble_generic hg hk) = K := by
  let A := L.assemble hg K
  have he : C.project j A = G := L.project_assemble hg hk
  have same (G' : Set ZFSet.{u}) (h' : IsGeneric I.prev.poset G') (e : G' = G) :
      (L.dense h').image A = (L.dense hg).image A := by subst G'; rfl
  exact (same _ (I.prev_generic (L.assemble_generic hg hk)) he).trans
    ((L.dense hg).image_inverse hk)

/-- The assembled extension equals the two-step extension. -/
theorem assemble_extension (hg : IsGeneric I.prev.poset G)
    (hk : IsGeneric (L.table.cone.poset hg) K) :
    (M.extend _ (L.assemble_generic hg hk)).carrier =
      ((M.extend _ hg).extend _ hk).carrier := by
  have same (G' K' : Set ZFSet.{u}) (hg' : IsGeneric I.prev.poset G')
      (hk' : IsGeneric (L.table.cone.poset hg') K') (eg : G' = G) (ek : K' = K) :
      ((M.extend _ hg').extend _ hk').carrier = ((M.extend _ hg).extend _ hk).carrier := by
    subst G' K'
    rfl
  exact (L.extension (L.assemble_generic hg hk)).trans
    (same _ _ _ _ (L.project_assemble hg hk) (L.filter_assemble hg hk))

/-- A Case 2 Borel stage preserves the countable chain condition. -/
theorem ccc : HasCCC M.carrier I.poset :=
  CaptureBranch.successor_ccc I L.table.cone.ccc fun _ hg ↦
    CaptureBranch.dense_ccc (L.dense hg) (L.table.cone.poset_ccc hg)

end Link

end TopologyByExample.Forcing.CaptureBorelStep
