/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredModel.CodeName
public import TopologyByExample.Forcing.MeasuredModel.Family
public import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.MeasuredModel.Elementary
import TopologyByExample.Forcing.PartitionForcing.Avoid
import TopologyByExample.Forcing.RandomGuess.Mix
import TopologyByExample.Forcing.RandomGuess.Names
import TopologyByExample.Forcing.Examples.MartinAxiom

/-!
# Names for a nested family and for two predictors

We write the properties of nested families, of predictors, and of codes of points as formulas with
bounded quantifiers. Hence conditions in a generic set force them. We also construct tables of
names for functions on the natural numbers.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MeasuredModel

open TransitiveModel PPointLimit PartitionTight PartitionForcing RandomGuess PointKept Encodable
open CanjarIteration

/-! ### Names -/

/-- Names for a smaller set of conditions are names. -/
theorem isName_of_subset {P Q τ : ZFSet.{u}} (h : P ⊆ Q) (hτ : IsName P τ) : IsName Q τ := by
  induction hr : τ.rank using WellFoundedLT.induction generalizing τ with | _ o ih
  refine isName_iff.mpr fun z hz ↦ ?_
  obtain ⟨σ, p, rfl, hp, hσ⟩ := isName_iff.mp hτ z hz
  refine ⟨σ, p, rfl, h hp, ih σ.rank ?_ hσ rfl⟩
  have h1 : σ ∈ ({σ} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
  have h2 : ({σ} : ZFSet.{u}) ∈ ZFSet.pair σ p := by unfold ZFSet.pair; simp
  exact hr ▸ ((ZFSet.rank_lt_of_mem h1).trans (ZFSet.rank_lt_of_mem h2)).trans
    (ZFSet.rank_lt_of_mem hz)

/-- The assignment given by a list of sets. -/
@[expose] noncomputable def asg (l : List ZFSet.{u}) (i : ℕ) : ZFSet.{u} := l.getD i ∅

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

/-- True statements about the values of names are forced by a condition in the generic set. -/
theorem exists_forces_asg (hG : IsGeneric P G) {R : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hR : PureFormula R) {l : List ZFSet.{u}} (hl : ∀ τ ∈ l, τ ∈ M.carrier ∧ IsName P.P τ)
    (h : R (M.extend P hG).carrier fun i ↦ val G (asg l i)) :
    ∃ p ∈ G, ∀ K, ∀ hK : IsGeneric P K, p ∈ K →
      R (M.extend P hK).carrier fun i ↦ val K (asg l i) := by
  have ha (i : ℕ) : asg l i ∈ M.carrier ∧ IsName P.P (asg l i) := by
    rw [asg, List.getD_eq_getElem?_getD]
    rcases hi : l[i]? with _ | τ
    · exact ⟨empty_mem _, isName_empty _⟩
    · exact hl τ (List.mem_of_getElem? hi)
  obtain ⟨X, -, -, -, hX⟩ := exists_forced_set (P := P) hR (fun i ↦ (ha i).1) fun i ↦ (ha i).2
  obtain ⟨p, hp, hpX⟩ := (hX G hG).mp h
  exact ⟨p, hp, fun K hK hpK ↦ (hX K hK).mpr ⟨p, hpK, hpX⟩⟩

/-! ### Formulas -/

/-- The members of `X` are functions which are bounded by the identity, and the values at a place
determine all earlier values. -/
@[expose] def NestedF (w X : ZFSet.{u}) : Prop :=
  ∀ x ∈ X, ZFSet.IsFunc w w x ∧ (∀ i ∈ w, ∀ v ∈ w, ZFSet.pair i v ∈ x → v ⊆ i) ∧
    ∀ y ∈ X, ∀ i ∈ w, ∀ j ∈ w, i ⊆ j → ∀ v ∈ w, ZFSet.pair j v ∈ x → ZFSet.pair j v ∈ y →
      ∀ a ∈ w, ZFSet.pair i a ∈ x → ZFSet.pair i a ∈ y

/-- The functions `g` and `h` guess the values of the members of `X` along `r` infinitely
often. -/
@[expose] def HitF (w X r g h : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc w w g ∧ ZFSet.IsFunc w w h ∧ ∀ x ∈ X, ∀ N ∈ w, ∃ n ∈ w, N ⊆ n ∧ ∃ k ∈ w,
    ZFSet.pair n k ∈ r ∧ ∃ v ∈ w, ZFSet.pair k v ∈ x ∧ (ZFSet.pair n v ∈ g ∨ ZFSet.pair n v ∈ h)

/-- The places of the lengths. -/
@[expose] noncomputable def evenRel : ZFSet.{u} := pairs fun m j ↦ 2 * m = j

/-- The places of the values of the point. -/
@[expose] noncomputable def oddRel : ZFSet.{u} := pairs fun i j ↦ 2 * i + 1 = j

/-- The lengths assigned to the values. -/
@[expose] noncomputable def sqRel : ZFSet.{u} := pairs fun k v ↦ (k + 1) ^ 2 = v

/-- The first component of a code of a pair. -/
@[expose] noncomputable def fstRel : ZFSet.{u} := pairs fun i a ↦ i.unpair.1 = a

/-- The second component of a code of a pair. -/
@[expose] noncomputable def sndRel : ZFSet.{u} := pairs fun i a ↦ i.unpair.2 = a

/-- The function with the table `D` codes the lengths for `r` and the point assigned to `z`. -/
@[expose] def CodeF (w r z Γ D e o s a b : ZFSet.{u}) : Prop :=
  (∀ m ∈ w, ∀ k ∈ w, ∀ j ∈ w, ∀ v ∈ w, ZFSet.pair m k ∈ r → ZFSet.pair m j ∈ e →
    ZFSet.pair k v ∈ s → ∃ t ∈ Γ, ZFSet.pair t (ZFSet.pair j v) ∈ D) ∧
  ∀ i ∈ w, ∀ j ∈ w, ZFSet.pair i j ∈ o → ∀ v ∈ w,
    (∃ t ∈ Γ, ZFSet.pair t (ZFSet.pair j v) ∈ D) → ∀ c ∈ w, ZFSet.pair i c ∈ a → ∀ d ∈ w,
      ZFSet.pair i d ∈ b → (ZFSet.pair c d ∈ z → ∃ y ∈ v, y ∈ v) ∧ ∀ y ∈ v, ZFSet.pair c d ∈ z

/-- The statement about a nested family and two predictors is a formula. -/
theorem pure_hitF : PureFormula fun (_ : Set ZFSet.{u}) ρ ↦
    HitF (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  unfold HitF
  refine .and (PureDelta0.isFunc _ _ _).toPureFormula
    (.and (PureDelta0.isFunc _ _ _).toPureFormula ?_)
  pure_terms

/-- The statement about the member `z` of the nested family is a formula. -/
theorem pure_codeF : PureFormula fun (_ : Set ZFSet.{u}) ρ ↦
    (ρ 2 ∈ ρ 10 ∧ ZFSet.IsFunc (ρ 0) (ρ 0) (ρ 1) ∧ NestedF (ρ 0) (ρ 10)) ∧
      CodeF (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8) (ρ 9) := by
  unfold NestedF CodeF
  refine .and (.and (PureDelta0.mem _ _).toPureFormula
    (.and (PureDelta0.isFunc _ _ _).toPureFormula (pure_ball _ (.and
      (PureDelta0.isFunc _ _ _).toPureFormula ?_)))) ?_ <;> pure_terms

section Meaning

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X r z Γ D : ZFSet.{u}} {L f : ℕ → ℕ}

/-- Nested families satisfy the formula. -/
theorem nestedF_of_isNested (h : IsNested V X) : NestedF ZFSet.omega X := by
  have hf {x} (hx : x ∈ X) := (mem_omegaFunsIn.mp (h.sub hx)).2
  refine fun x hx ↦ ⟨hf hx, fun i hi v _ hv ↦ ?_, fun y hy i hi j hj hij v _ h1 h2 a _ ha ↦ ?_⟩
  · have := h.bound x hx i hi
    rwa [apply_eq_of_mem (isFunction_of_isFunc (hf hx)) hv] at this
  · have h3 := h.nested x hx y hy i hi j hj hij (by
      rw [apply_eq_of_mem (isFunction_of_isFunc (hf hx)) h1,
        apply_eq_of_mem (isFunction_of_isFunc (hf hy)) h2])
    rw [apply_eq_of_mem (isFunction_of_isFunc (hf hx)) ha] at h3
    exact h3 ▸ pair_apply_mem (isFunction_of_isFunc (hf hy)) ((dom_eq_of_isFunc (hf hy)).symm ▸ hi)

/-- Families in the model which satisfy the formula are nested. -/
theorem isNested_of_nestedF (hX : X ∈ V) (h : NestedF ZFSet.omega X) : IsNested V X := by
  have hp {x i} (hx : x ∈ X) (hi : i ∈ ZFSet.omega) : ZFSet.pair i (apply x i) ∈ x :=
    pair_apply_mem (isFunction_of_isFunc (h x hx).1) ((dom_eq_of_isFunc (h x hx).1).symm ▸ hi)
  have hv {x i} (hx : x ∈ X) (hi : i ∈ ZFSet.omega) : apply x i ∈ ZFSet.omega :=
    apply_mem_codomain (h x hx).1 hi
  refine ⟨fun x hx ↦ mem_omegaFunsIn.mpr ⟨trans hX hx, (h x hx).1⟩,
    fun x hx i hi ↦ (h x hx).2.1 i hi _ (hv hx hi) (hp hx hi), fun x hx y hy i hi j hj hij he ↦ ?_⟩
  exact (apply_eq_of_mem (isFunction_of_isFunc (h y hy).1) ((h x hx).2.2 y hy i hi j hj hij _
    (hv hx hj) (hp hx hj) (he ▸ hp hy hj) _ (hv hx hi) (hp hx hi))).symm

/-- The meaning of the formula for codes. -/
theorem codeF_iff (hr : ∀ i j : ℕ, ZFSet.pair (zfNat i) (zfNat j) ∈ r ↔ L i = j)
    (hf : ∀ j v : ℕ, (∃ t ∈ Γ, ZFSet.pair t (ZFSet.pair (zfNat j) (zfNat v)) ∈ D) ↔ f j = v) :
    CodeF ZFSet.omega r z Γ D evenRel oddRel sqRel fstRel sndRel ↔
      lenF f = len L ∧ ptF f = pointOf z := by
  constructor
  · rintro ⟨h1, h2⟩
    refine ⟨funext fun m ↦ (hf _ _).mp (h1 _ (zfNat_mem_omega m) _ (zfNat_mem_omega (L m)) _
      (zfNat_mem_omega (2 * m)) _ (zfNat_mem_omega _) ((hr _ _).mpr rfl) (pair_mem.mpr rfl)
      (pair_mem.mpr rfl)), funext fun i ↦ ?_⟩
    obtain ⟨h3, h4⟩ := h2 _ (zfNat_mem_omega i) _ (zfNat_mem_omega (2 * i + 1)) (pair_mem.mpr rfl)
      _ (zfNat_mem_omega (f (2 * i + 1))) ((hf _ _).mpr rfl) _ (zfNat_mem_omega i.unpair.1)
      (pair_mem.mpr rfl) _ (zfNat_mem_omega i.unpair.2) (pair_mem.mpr rfl)
    rw [ptF, pointOf, decide_eq_decide]
    refine ⟨fun h ↦ h4 _ (zfNat_mem_iff.mpr (Nat.pos_of_ne_zero h)), fun h h0 ↦ ?_⟩
    obtain ⟨y, hy, -⟩ := h3 h
    rw [h0] at hy
    exact ZFSet.notMem_empty _ hy
  · rintro ⟨h1, h2⟩
    refine ⟨fun m hm k hk j hj v hv hmk hmj hkv ↦ ?_, fun i hi j hj hij v hv ht c hc hic d hd hid ↦
      ?_⟩
    · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      obtain ⟨v, rfl⟩ := mem_omega_iff.mp hv
      obtain rfl := (hr _ _).mp hmk
      obtain rfl := pair_mem.mp hmj
      obtain rfl := pair_mem.mp hkv
      exact (hf _ _).mpr (congrFun h1 m)
    · obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      obtain ⟨v, rfl⟩ := mem_omega_iff.mp hv
      obtain ⟨c, rfl⟩ := mem_omega_iff.mp hc
      obtain ⟨d, rfl⟩ := mem_omega_iff.mp hd
      obtain rfl := pair_mem.mp hij
      obtain rfl := pair_mem.mp hic
      obtain rfl := pair_mem.mp hid
      obtain rfl := (hf _ _).mp ht
      have h := congrFun h2 i
      rw [ptF, pointOf, decide_eq_decide] at h
      refine ⟨fun hz ↦ ⟨_, zfNat_mem_iff.mpr (Nat.pos_of_ne_zero (h.mpr hz)),
        zfNat_mem_iff.mpr (Nat.pos_of_ne_zero (h.mpr hz))⟩, fun y hy ↦ h.mp fun h0 ↦ ?_⟩
      rw [h0] at hy
      exact ZFSet.notMem_empty _ hy

end Meaning

/-! ### Tables -/

/-- Graphs of primitive recursive functions belong to every model. -/
private theorem graph_mem {V : Set ZFSet.{u}} [TransitiveModel V] {g : ℕ → ℕ} (hg : Primrec g) :
    pairs.{u} (fun a b ↦ g a = b) ∈ V := by
  have hA := arithClosed_reals (V := V)
  exact pairs_mem (by arith hA [hg])

/-- The constants of the formula for codes belong to every model. -/
theorem codeRels_mem {V : Set ZFSet.{u}} [TransitiveModel V] : evenRel.{u} ∈ V ∧ oddRel.{u} ∈ V ∧
    sqRel.{u} ∈ V ∧ fstRel.{u} ∈ V ∧ sndRel.{u} ∈ V := by
  have h2 : Primrec fun m : ℕ ↦ 2 * m := Primrec.nat_mul.comp (.const 2) .id
  have h4 : Primrec fun v : ℕ ↦ (v + 1) ^ 2 :=
    (Primrec.nat_mul.comp Primrec.succ Primrec.succ).of_eq fun v ↦ by rw [sq]
  exact ⟨graph_mem h2, graph_mem (Primrec.succ.comp h2), graph_mem h4,
    graph_mem (Primrec.fst.comp Primrec.unpair), graph_mem (Primrec.snd.comp Primrec.unpair)⟩

/-- A function on the natural numbers in a generic extension by a proper poset has a table of names
in the ground model. -/
theorem exists_table (hP : IsProperIn M.carrier P) (hG : IsGeneric P G) {f : ℕ → ℕ}
    (hf : pairs.{u} (fun j v ↦ f j = v) ∈ (M.extend P hG).carrier) :
    ∃ D ∈ M.carrier, Table P ZFSet.omega ZFSet.omega grid D ∧ ∀ j v : ℕ,
      (∃ t ∈ G, ZFSet.pair t (ZFSet.pair (zfNat j) (zfNat v)) ∈ D) ↔ f j = v := by
  obtain ⟨τ, hτ, hn, hτv⟩ := id hf
  obtain ⟨θ, N, hm, hx, hPN, -⟩ := exists_model_generic hP hG
    (xs := [τ, P.one, powersetIn M.carrier P.P]) (by
      simp [hτ, powersetIn_mem P.P_mem, trans P.P_mem P.one_mem_P])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hx
  obtain ⟨⟨hτN, -⟩, ⟨ho, -⟩, -, hpow⟩ := hx
  have hω := omega_in hm hPN
  have hfn : ZFSet.IsFunc ZFSet.omega ZFSet.omega (pairs.{u} fun j v ↦ f j = v) := by
    refine ⟨fun q hq ↦ ?_, fun j hj ↦ ?_⟩
    · obtain ⟨j, v, rfl, -⟩ := mem_pairs.mp hq
      exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩
    · obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      refine ⟨_, pair_mem.mpr rfl, fun y hy ↦ ?_⟩
      obtain ⟨j', v, h1, h2⟩ := mem_pairs.mp hy
      obtain ⟨h3, rfl⟩ := ZFSet.pair_inj.mp h1
      rw [← h2, zfNat_injective h3]
  have hap (j : ℕ) : apply (pairs.{u} fun j v ↦ f j = v) (zfNat j) = zfNat (f j) :=
    apply_eq_of_mem (isFunction_of_isFunc hfn) (pair_mem.mpr rfl)
  obtain ⟨D, hD, hDT, h⟩ := exists_table_of_name hm hpow hPN ho hG hω hω (prod_in hm hω hω)
    ((mem_genericSubmodel_iff _ hG.one_mem).mpr ⟨τ, hτN, hn, hτv⟩) hfn fun x hx ↦
      ZFSet.pair_mem_prod.mpr ⟨hx, apply_mem_codomain hfn hx⟩
  have h' (j : ℕ) : ∃ w ∈ G, ZFSet.pair w (ZFSet.pair (zfNat j) (zfNat (f j))) ∈ D :=
    hap j ▸ h _ (zfNat_mem_omega j)
  refine ⟨D, hm.trans hD, hDT, fun j v ↦ ⟨fun ⟨t, ht, htD⟩ ↦ ?_, fun h ↦ h ▸ h' j⟩⟩
  obtain ⟨w, hw, hwD⟩ := h' j
  obtain ⟨r, -, h1, h2⟩ := hG.directed ht hw
  exact zfNat_injective (hDT.unique (hDT.down h2 hwD) (hDT.down h1 htD))

/-- The table which agrees with `E` at the even places and with `D` at the odd places. -/
@[expose] noncomputable def mixTable (E D : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun y ↦ ∃ (t : ZFSet.{u}) (j v : ℕ), y =
    ZFSet.pair t (ZFSet.pair (zfNat j) (zfNat v)) ∧ if Even j then y ∈ E else y ∈ D) (E ∪ D)

/-- The elements of the mixed table. -/
theorem mem_mixTable {E D t : ZFSet.{u}} {j v : ℕ} :
    ZFSet.pair t (ZFSet.pair (zfNat j) (zfNat v)) ∈ mixTable E D ↔
      if Even j then ZFSet.pair t (ZFSet.pair (zfNat j) (zfNat v)) ∈ E
      else ZFSet.pair t (ZFSet.pair (zfNat j) (zfNat v)) ∈ D := by
  rw [mixTable, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, t', j', v', he, h⟩
    obtain ⟨rfl, h1⟩ := ZFSet.pair_inj.mp he
    obtain ⟨h2, h3⟩ := ZFSet.pair_inj.mp h1
    obtain rfl := zfNat_injective h2
    exact h
  · intro h
    refine ⟨ZFSet.mem_union.mpr ?_, t, j, v, rfl, h⟩
    split_ifs at h
    exacts [.inl h, .inr h]

/-- The mixed table belongs to the model. -/
theorem mixTable_mem {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V} {E D : ZFSet.{u}}
    (hE : E ∈ V) (hD : D ∈ V) (hET : Table Q ZFSet.omega ZFSet.omega grid E)
    (hDT : Table Q ZFSet.omega ZFSet.omega grid D) : mixTable E D ∈ V := by
  have he : evenRel.{u} ∈ V := codeRels_mem.1
  have hP := Q.P_mem
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hU := union_mem hE hD
  have h1 : ZFSet.sep (fun y ↦ ∃ t ∈ Q.P, ∃ j ∈ ZFSet.omega, ∃ v ∈ ZFSet.omega,
      y = ZFSet.pair t (ZFSet.pair j v) ∧ (((∃ m ∈ ZFSet.omega, ZFSet.pair m j ∈ evenRel) ∧ y ∈ E) ∨
        ((¬∃ m ∈ ZFSet.omega, ZFSet.pair m j ∈ evenRel) ∧ y ∈ D))) (E ∪ D) ∈ V :=
    sep_mem_of_definable (by zfdef) hU
  have hev (j : ℕ) : (∃ m ∈ ZFSet.omega.{u}, ZFSet.pair m (zfNat j) ∈ evenRel) ↔ Even j := by
    rw [even_iff_two_dvd]
    constructor
    · rintro ⟨m, hm, h⟩
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      exact ⟨m, (pair_mem.mp h).symm⟩
    · rintro ⟨m, h⟩
      exact ⟨_, zfNat_mem_omega m, pair_mem.mpr h.symm⟩
  convert h1 using 1
  ext y
  rw [mixTable, ZFSet.mem_sep, ZFSet.mem_sep]
  refine and_congr_right fun hy ↦ ⟨?_, ?_⟩
  · rintro ⟨t, j, v, rfl, h⟩
    have ht : t ∈ Q.P := (ZFSet.mem_union.mp hy).elim (fun h ↦ (hET.mem h).1) fun h ↦ (hDT.mem h).1
    refine ⟨t, ht, _, zfNat_mem_omega j, _, zfNat_mem_omega v, rfl, ?_⟩
    rw [hev]
    split_ifs at h with hj
    exacts [.inl ⟨hj, h⟩, .inr ⟨hj, h⟩]
  · rintro ⟨t, -, j, hj, v, hv, rfl, h⟩
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    obtain ⟨v, rfl⟩ := mem_omega_iff.mp hv
    refine ⟨t, j, v, rfl, ?_⟩
    rw [hev] at h
    rcases h with ⟨hj, h⟩ | ⟨hj, h⟩
    · rwa [ite_eq_left hj]
    · rwa [ite_eq_right hj]

/-- The mixture of two tables is a table. -/
theorem table_mixTable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
    {E D : ZFSet.{u}} (hE : Table Q ZFSet.omega ZFSet.omega grid E)
    (hD : Table Q ZFSet.omega ZFSet.omega grid D) :
    Table Q ZFSet.omega ZFSet.omega grid (mixTable E D) := by
  have hs {y} (hy : y ∈ mixTable E D) : y ∈ ZFSet.prod Q.P grid :=
    (ZFSet.mem_union.mp (ZFSet.mem_sep.mp hy).1).elim (hE.sub ·) (hD.sub ·)
  have hc {t x a} (h : ZFSet.pair t (ZFSet.pair x a) ∈ mixTable E D) :
      ∃ j v : ℕ, x = zfNat j ∧ a = zfNat v := by
    obtain ⟨h1, h2⟩ := ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hs h)).2
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp h1
    obtain ⟨v, rfl⟩ := mem_omega_iff.mp h2
    exact ⟨j, v, rfl, rfl⟩
  refine ⟨fun y hy ↦ hs hy, fun {p q x} hle h ↦ ?_, fun {p x a b} h h' ↦ ?_,
    fun h ↦ (ZFSet.pair_mem_prod.mp (hs h)).2, fun p hp x hx ↦ ?_⟩
  · obtain ⟨j, hj, v, hv, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hs h)).2
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    obtain ⟨v, rfl⟩ := mem_omega_iff.mp hv
    rw [mem_mixTable] at h ⊢
    split_ifs at h ⊢
    exacts [hE.down hle h, hD.down hle h]
  · obtain ⟨j, v, rfl, rfl⟩ := hc h
    obtain ⟨j', v', h1, rfl⟩ := hc h'
    rw [mem_mixTable] at h h'
    split_ifs at h h'
    exacts [hE.unique h h', hD.unique h h']
  · obtain ⟨j, rfl⟩ := mem_omega_iff.mp hx
    by_cases hj : Even j
    · obtain ⟨q, a, hq, ha⟩ := hE.dense p hp _ hx
      obtain ⟨v, rfl⟩ := mem_omega_iff.mp (hE.mem ha).2.2
      exact ⟨q, _, hq, mem_mixTable.mpr (by rwa [ite_eq_left hj])⟩
    · obtain ⟨q, a, hq, ha⟩ := hD.dense p hp _ hx
      obtain ⟨v, rfl⟩ := mem_omega_iff.mp (hD.mem ha).2.2
      exact ⟨q, _, hq, mem_mixTable.mpr (by rwa [ite_eq_right hj])⟩

end TopologyByExample.Forcing.MeasuredModel
