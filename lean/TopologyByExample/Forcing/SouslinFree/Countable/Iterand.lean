/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverHitting.Decision
public import TopologyByExample.Forcing.SouslinFree.Countable.Table

/-!
# Iterands preserving sets which meet rows

A set H of natural numbers may meet every member of a countable elementary submodel N which meets
all rows of a relation e in N between a set J and ω. An iterand is row preserving if below each
condition of N there is an N-generic condition forcing H to keep this property for N[G]. For a
poset this is the requirement that countably many subsets of the poset, given outside N by the
tables in N and the set H, be predense below one N-generic condition.

The relation named by a table on the preceding stage has a name in the submodel. The
construction of that name adapts the reading of tables for the Laver model written by Codex
(OpenAI's AI model) under the direction of David R. MacIver.

For relations between natural numbers the notions have shorter names in the namespace `RowHitting`.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.IndexedRows

open TransitiveModel ZFFormula PPointLimit
open LaverHitting (choices reflect_relation)

/-- The set W of natural numbers meets every row of the relation e. -/
def MeetsSet (J : ZFSet.{u}) (e W : ZFSet.{u}) : Prop :=
  W ⊆ ZFSet.omega ∧ ∀ m ∈ J, ∃ i ∈ W, ZFSet.pair m i ∈ e

/-- Below every condition some element of each row of e can be put into the set named by D. -/
def SetTable (J : ZFSet.{u}) {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V)
    (e D : ZFSet.{u}) : Prop :=
  ∀ R ∈ Q.P, ∀ m ∈ J, ∃ i ∈ ZFSet.omega, ZFSet.pair m i ∈ e ∧
    ∃ a ∈ Q.P, Q.Le a R ∧ ZFSet.pair a i ∈ D

/-- The relation e is named by the table E, evaluated by the generic set G. -/
def Evaluates (J : ZFSet.{u}) (G : Set ZFSet.{u}) (E e : ZFSet.{u}) : Prop :=
  e ⊆ ZFSet.prod J ZFSet.omega ∧ ∀ m ∈ J, ∀ i ∈ ZFSet.omega,
    ZFSet.pair m i ∈ e ↔ ∃ c ∈ G, ZFSet.pair c (ZFSet.pair m i) ∈ E

/-- Generic conditions for countable elementary submodels can be found which retain a given
set meeting all members of the submodel that meet every row of the relation e. -/
def RowPreservingFor (J : ZFSet.{u}) (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V)
    (e : ZFSet.{u}) : Prop :=
  ∀ {θ N H T : ZFSet.{u}}, θ ∈ V → IsRegularCardinalIn V θ → aleph1In V ∈ θ →
    powersetIn V Q.P ∈ heredCardLtIn V θ →
    IsCountableElemSubmodel V N (heredCardLtIn V θ) → Q.P ∈ N → Q.le ∈ N → J ∈ N → e ∈ N →
    MeetsSet J e ZFSet.omega → H ∈ V → (∀ W ∈ N, MeetsSet J e W → ∃ i ∈ W, i ∈ H) →
    T ∈ N → T ∈ Q.P →
    ∃ S, Q.Le S T ∧ IsNGenericIn V Q N S ∧
      ∀ D ∈ N, SetTable J Q e D → IsPredenseBelow Q (choices Q D H) S

/-- Keep a particular hitting set. The submodel must contain the parameter `c`. -/
def Retains (J : ZFSet.{u}) (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V)
    (e c H : ZFSet.{u}) : Prop :=
  ∀ {θ N T : ZFSet.{u}}, θ ∈ V → IsRegularCardinalIn V θ → aleph1In V ∈ θ →
    powersetIn V Q.P ∈ heredCardLtIn V θ →
    IsCountableElemSubmodel V N (heredCardLtIn V θ) → Q.P ∈ N → Q.le ∈ N → J ∈ N → e ∈ N → c ∈ N →
    MeetsSet J e ZFSet.omega → H ∈ V → (∀ W ∈ N, MeetsSet J e W → ∃ i ∈ W, i ∈ H) →
    T ∈ N → T ∈ Q.P →
    ∃ S, Q.Le S T ∧ IsNGenericIn V Q N S ∧
      ∀ D ∈ N, SetTable J Q e D → IsPredenseBelow Q (LaverHitting.choices Q D H) S

/-- An unrestricted row preservation hypothesis can always be specialized. -/
theorem RowPreservingFor.retains {J e c H : ZFSet.{u}} {V : Set ZFSet.{u}} [TransitiveModel V]
    {Q : ForcingPoset V} (h : RowPreservingFor J V Q e) : Retains J V Q e c H :=
  fun h1 h2 h3 h4 h5 h6 h7 h8 h9 _ ↦ h h1 h2 h3 h4 h5 h6 h7 h8 h9

/-- The preservation property for every relation. -/
def RowPreserving (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V) : Prop :=
  ∀ J e, RowPreservingFor J V Q e

variable {M : CTM.{u}} {Q : ForcingPoset M.carrier} {J θ N D E Z m i : ZFSet.{u}}

private theorem table_name (hm : Model M.carrier θ N) (hP : Q.P ∈ N) (hw : Z ∈ N)
    (hD : D ∈ N) :
    ∃ σ ∈ N, ∀ z, z ∈ σ ↔
      ∃ p ∈ Q.P, ∃ i ∈ Z, ZFSet.pair p i ∈ D ∧ z = ZFSet.pair (check ∅ i) p := by
  let V := heredCardLtIn M.carrier θ
  have ht := heredCardLtIn_isTransitive hm.mem hm.regular.1
  have he := hm.elem.2.2
  have hz := elemSubmodel_empty_mem hm.mem hm.regular hm.omega he ⟨_, hP⟩
  obtain ⟨C, hc, hC⟩ := exists_checkImage_mem_heredCardLtIn hm.mem hm.regular hm.omega (he.1 hw)
  let R (c p : ZFSet.{u}) := ∃ i ∈ Z, ZFSet.pair p i ∈ D ∧ c = check ∅ i
  let σ := ZFSet.pairSep R C Q.P
  have hd : Definable2 M.carrier R := DefinablePred.bex_const M.model.trans (hm.trans hw)
    ((Delta0Pred.pair_mem_const M.model.trans nonempty (hm.trans hD) 2 0).toDefinable.and
      ((definable2_check (empty_mem M.carrier)).reindex (fun | 0 => 0 | _ => 1)))
  have hσ : σ ∈ V := by
    have hc' := ((mem_heredCardLtIn hm.mem hm.regular.1).mp hc).1
    refine subset_mem_heredCardLtIn_of_mem hm.mem hm.regular.1 (pairSep_mem hd hc' Q.P_mem)
      (prod_mem_heredCardLtIn hm.mem hm.regular hm.omega hc (he.1 hP)) ?_
    intro z h
    obtain ⟨c, hc', p, hp, rfl, _⟩ := ZFSet.mem_pairSep.mp h
    exact ZFSet.pair_mem_prod.mpr ⟨hc', hp⟩
  have hiff (z) : z ∈ σ ↔ ∃ p ∈ Q.P, ∃ i ∈ Z, ZFSet.pair p i ∈ D ∧
      z = ZFSet.pair (check ∅ i) p := by
    constructor
    · intro h
      obtain ⟨c, _, p, hp, rfl, i, hi, hd', rfl⟩ := ZFSet.mem_pairSep.mp h
      exact ⟨p, hp, i, hi, hd', rfl⟩
    rintro ⟨p, hp, i, hi, hd', rfl⟩
    exact ZFSet.mem_pairSep.mpr ⟨_, (hC _).mpr ⟨i, hi, rfl⟩, p, hp, rfl, i, hi, hd', rfl⟩
  refine ⟨σ, ?_, hiff⟩
  let ρ : ℕ → ZFSet.{u} := fun | 0 => Q.P | 1 => Z | 2 => D | _ => ∅
  have hρ (j) : ρ j ∈ N := by rcases j with _ | _ | _ | _ <;> assumption
  obtain ⟨φ, hφ⟩ := PureFormula.all ((PureDelta0.mem 0 1).toPureFormula.iff
    (PureFormula.bex 2 (PureFormula.bex 4 ((PureDelta0.pair_mem 1 0 6).toPureFormula.and
      (PureFormula.ex (((pureFormula_isCheck.reindex (fun | 0 => 8 | 1 => 1 | _ => 0))).and
        (PureDelta0.isPair 0 2 3).toPureFormula))))))
  refine elemSubmodel_mem_of_unique_def he (φ := φ) hρ hσ fun X hx ↦ ?_
  rw [hφ {z | z ∈ V} (fun _ _ hu hv ↦ ht _ hu hv) _ (fun j ↦ by
    cases j with
    | zero => exact hx
    | succ j => exact he.1 (hρ j))]
  have heq (z) : (∃ p ∈ Q.P, ∃ i ∈ Z, ZFSet.pair p i ∈ D ∧
      ∃ c ∈ V, (∃ f ∈ V, IsCheckApprox ∅ f ∧ i ∈ dom f ∧ ZFSet.pair i c ∈ f) ∧
        z = ZFSet.pair c p) ↔ z ∈ σ := by
    rw [hiff]
    constructor
    · rintro ⟨p, hp, i, hi, hd', c, _, ⟨f, _, hf, hi', hic⟩, rfl⟩
      have hce := (apply_eq_of_mem hf.1 hic).symm.trans (hf.apply_eq hi')
      exact ⟨p, hp, i, hi, hd', by rw [hce]⟩
    rintro ⟨p, hp, i, hi, hd', rfl⟩
    have hi' := ht _ (he.1 hw) hi
    exact ⟨p, hp, i, hi, hd', _, check_mem_heredCardLtIn hm.mem hm.regular hm.omega
      (he.1 hz) hi', exists_checkApprox_mem_heredCardLtIn hm.mem hm.regular hm.omega
        (he.1 hz) hi', rfl⟩
  constructor
  · intro h
    exact ZFSet.ext fun z ↦
      ⟨fun h' ↦ (heq z).mp ((h z (ht _ hx h')).mp h'),
        fun h' ↦ (h z (ht _ hσ h')).mpr ((heq z).mpr h')⟩
  rintro rfl z _
  exact (heq z).symm

/-- The canonical name for the relation given by a table of rows. -/
theorem row_name (hm : Model M.carrier θ N) (hP : Q.P ∈ N) (ho : Q.one = ∅) (hj : J ∈ N)
    (hE : E ∈ N)
    (hsub : ∀ c m i, ZFSet.pair c (ZFSet.pair m i) ∈ E → c ∈ Q.P) :
    ∃ ε ∈ N, IsName Q.P ε ∧ ∀ G : Set ZFSet.{u}, IsGeneric Q G →
      Evaluates J G E (val G ε) := by
  have hw := elemSubmodel_omega_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hP⟩
  have hZ : ZFSet.prod J ZFSet.omega ∈ N := by
    have h := reflect_relation hm.mem hm.regular hm.omega hm.elem.2.2 hj hw
      (P := fun a _ ↦ a = a) (Delta0Pred.eq nonempty 0 0).toDefinable
      (PureDelta0.eq 1 1).toPureFormula (ρ := fun _ ↦ E) (fun _ ↦ hE) fun _ _ _ _ ↦ Iff.rfl
    convert h using 1
    ext z
    simp [ZFSet.mem_pairSep, ZFSet.mem_prod]
  obtain ⟨σ, hσ, hs⟩ := table_name (Q := Q) hm hP hZ hE
  refine ⟨σ, hσ, isName_iff.mpr fun z h ↦ ?_, fun G hg ↦ ?_⟩
  · obtain ⟨p, hp, i, _, _, rfl⟩ := (hs _).mp h
    exact ⟨_, p, rfl, hp, isName_check (ho ▸ Q.one_mem_P) _⟩
  have hz : (∅ : ZFSet.{u}) ∈ G := ho ▸ hg.one_mem
  refine ⟨fun x h ↦ ?_, fun m hm' i hi ↦ ?_⟩
  · obtain ⟨c, p, hc, -, rfl⟩ := mem_val.mp h
    obtain ⟨r, _, j, hj, -, heq⟩ := (hs _).mp hc
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    rwa [val_check hz]
  constructor
  · intro h
    obtain ⟨c, p, hc, hp, he⟩ := mem_val.mp h
    obtain ⟨r, _, j, hj, hd, heq⟩ := (hs _).mp hc
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    rw [val_check hz] at he
    exact ⟨_, hp, he ▸ hd⟩
  rintro ⟨c, hc, hce⟩
  exact mem_val.mpr ⟨_, c, (hs _).mpr ⟨c, hsub _ _ _ hce, _,
    ZFSet.pair_mem_prod.mpr ⟨hm', hi⟩, hce, rfl⟩, hc, val_check hz _⟩

/-- In a generic extension every row of the relation given by a full table is nonempty. -/
theorem Full.meets (h : Full J Q E) (hj : J ∈ M.carrier) (hE : E ∈ M.carrier) {G : Set ZFSet.{u}}
    (hg : IsGeneric Q G) (hm : m ∈ J) :
    ∃ i ∈ ZFSet.omega, ∃ c ∈ G, ZFSet.pair c (ZFSet.pair m i) ∈ E := by
  let Z := ZFSet.sep (fun a ↦ ∃ i ∈ ZFSet.omega, InRow Q E a m i) Q.P
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hZ : Z ∈ M.carrier := by
    have hf : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ i ∈ ρ 4, ∃ c ∈ ρ 1,
        ZFSet.pair (ρ 0) c ∈ ρ 2 ∧ ZFSet.pair c (ZFSet.pair (ρ 5) i) ∈ ρ 3) :=
      PureDelta0.bex 4 (PureDelta0.bex 2 ((PureDelta0.pair_mem 2 0 4).and
        (pair_pair_mem 0 7 1 5)))
    refine sep_mem_of_definable ((hf.toDefinable1 [Q.P, Q.le, E, ZFSet.omega, m] ?_).of_iff
      fun _ _ ↦ Iff.rfl) Q.P_mem
    have hmM := M.model.trans hj hm
    simp only [List.mem_cons, List.not_mem_nil, or_false]
    rintro _ (rfl | rfl | rfl | rfl | rfl)
    all_goals first | assumption | exact Q.P_mem | exact Q.le_mem
  obtain ⟨p, hp, hc⟩ := hg.meets_dense _ hZ fun r hr ↦ by
    obtain ⟨i, hi, a, ha, hrow⟩ := h r hr m hm
    exact ⟨a, ZFSet.mem_sep.mpr ⟨ha.mem_left, i, hi, hrow⟩, ha⟩
  obtain ⟨-, i, hi, c, hc, hpc, he⟩ := ZFSet.mem_sep.mp hc
  exact ⟨i, hi, c, hg.upward hp hc hpc, he⟩

end TopologyByExample.Forcing.IndexedRows

namespace TopologyByExample.Forcing.RowHitting

open TransitiveModel
open LaverHitting (choices)

/-! ### Relations between natural numbers -/

/-- The set W of natural numbers meets every row of the relation e. -/
def MeetsSet (e W : ZFSet.{u}) : Prop :=
  W ⊆ ZFSet.omega ∧ ∀ m ∈ ZFSet.omega, ∃ i ∈ W, ZFSet.pair m i ∈ e

/-- Below every condition some element of each row of e can be put into the set named by D. -/
def SetTable {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V)
    (e D : ZFSet.{u}) : Prop :=
  ∀ R ∈ Q.P, ∀ m ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega, ZFSet.pair m i ∈ e ∧
    ∃ a ∈ Q.P, Q.Le a R ∧ ZFSet.pair a i ∈ D

/-- The relation e is named by the table E, evaluated by the generic set G. -/
def Evaluates (G : Set ZFSet.{u}) (E e : ZFSet.{u}) : Prop :=
  e ⊆ ZFSet.prod ZFSet.omega ZFSet.omega ∧ ∀ m ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega,
    ZFSet.pair m i ∈ e ↔ ∃ c ∈ G, ZFSet.pair c (ZFSet.pair m i) ∈ E

/-- Generic conditions for countable elementary submodels can be found which retain a given
set meeting all members of the submodel that meet every row of the relation e. -/
def RowPreservingFor (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V)
    (e : ZFSet.{u}) : Prop :=
  ∀ {θ N H T : ZFSet.{u}}, θ ∈ V → IsRegularCardinalIn V θ → aleph1In V ∈ θ →
    powersetIn V Q.P ∈ heredCardLtIn V θ →
    IsCountableElemSubmodel V N (heredCardLtIn V θ) → Q.P ∈ N → Q.le ∈ N → e ∈ N →
    MeetsSet e ZFSet.omega → H ∈ V → (∀ W ∈ N, MeetsSet e W → ∃ i ∈ W, i ∈ H) →
    T ∈ N → T ∈ Q.P →
    ∃ S, Q.Le S T ∧ IsNGenericIn V Q N S ∧
      ∀ D ∈ N, SetTable Q e D → IsPredenseBelow Q (choices Q D H) S

/-- The preservation property for every relation. -/
def RowPreserving (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V) : Prop :=
  ∀ e, RowPreservingFor V Q e

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V} {e : ZFSet.{u}}

/-- For relations between natural numbers the index set belongs to each elementary submodel. -/
theorem rowPreservingFor_iff :
    RowPreservingFor V Q e ↔ IndexedRows.RowPreservingFor ZFSet.omega V Q e := by
  refine ⟨fun h θ N H T hθ hr h1 hs hn hP hl _ ↦ h hθ hr h1 hs hn hP hl,
    fun h θ N H T hθ hr h1 hs hn hP hl ↦ h hθ hr h1 hs hn hP hl ?_⟩
  exact elemSubmodel_omega_mem hθ hr (hr.1.1.isTransitive.mem_trans omega_mem_aleph1In h1) hn.2.2
    ⟨_, hP⟩

/-- Posets which preserve the rows of relations with every index set are row preserving. -/
theorem RowPreserving.of_indexed (h : IndexedRows.RowPreserving V Q) : RowPreserving V Q :=
  fun e ↦ rowPreservingFor_iff.mpr (h ZFSet.omega e)

end TopologyByExample.Forcing.RowHitting
