/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.MergingFamilies.Numbering
public import TopologyByExample.Forcing.SouslinFree.Countable.Iterand
import TopologyByExample.Forcing.CoherentTree.Branches
import TopologyByExample.Forcing.Internal.ElementarySeparation
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.ProperModels.TraceReflect
import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep

/-!
# The forcing with trees of finite sets preserves sets which meet rows

Let `e` be a relation on the natural numbers, and let a name be given for a set which meets all
rows of `e`. For each condition and each `m` the steps to conditions which put a member of the row
`m` into the named set form a member of the merging family. So finite sets `u l m` can be chosen,
with members `i l m` of the row `m`, such that the finite sets `u l (g l)` form a member of the
family for each function `g`. If the choice is made in a countable elementary submodel, then
for each `l` the set of the numbers `i l m` belongs to the submodel, and it meets all rows. A set
`K` which meets all such sets determines a function `g` for which all numbers `i l (g l)` belong to
`K`. A fusion over the submodel gives a generic condition which forces that `K` meets all sets with
names in the submodel which meet all rows.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MergeTree

open TransitiveModel FilterMiller PPointLimit RowHitting
open LaverHitting (choices column column_mem)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {H E P e D N θ i : ZFSet.{u}}
  {d r : Set (Finset ℕ)} {t : Finset ℕ}

/-- The condition `d` puts `i` into the set named by `D`. -/
def Col (P D i : ZFSet.{u}) (d : Set (Finset ℕ)) : Prop :=
  ∃ a ∈ P, ZFSet.pair a i ∈ D ∧ d ⊆ rd (Finset ℕ) a

omit [TransitiveModel V] in
theorem under_column [TransitiveModel V] {Q : ForcingPoset V} :
    Under (column Q D i) d ↔ Col Q.P D i d :=
  ⟨fun ⟨a, ha, h⟩ ↦ ⟨a, (ZFSet.mem_sep.mp ha).1, (ZFSet.mem_sep.mp ha).2, h⟩,
    fun ⟨a, h1, h2, h⟩ ↦ ⟨a, ZFSet.mem_sep.mpr ⟨h1, h2⟩, h⟩⟩

/-- Putting a number into a named set is definable. -/
theorem definable_col (hP : P ∈ V) {D i : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    {d : (ℕ → ZFSet.{u}) → Set (Finset ℕ)} (hD : DefTerm V D) (hi : DefTerm V i)
    (hd : STerm V d) : DefinablePred V (fun ρ ↦ Col P (D ρ) (i ρ) (d ρ)) := by
  have h1 : DefinablePred V (fun ρ ↦ d (fun n ↦ ρ (n + 1)) ⊆ rd (Finset ℕ) (ρ 0)) :=
    hd.shift.subset (.ofDef (.var 0))
  have h2 : DefinablePred V (fun ρ ↦ ZFSet.pair (ρ 0) (i fun n ↦ ρ (n + 1)) ∈
      D fun n ↦ ρ (n + 1)) := by
    have h3 := hD.shift
    have h4 := hi.shift
    zfdef [h3, h4]
  exact .bex' (.const hP) (h2.and h1)

/-- The set `B` consists of quadruples `(l, m, i, u)` such that the step `u` leads to a condition
which puts the member `i` of the row `m` into the set named by `D`. For all `l` and `m` there is
one, and choices for all `l` give members of the family. -/
def Selects (V : Set ZFSet.{u}) (H P e D : ZFSet.{u}) (r : Set (Finset ℕ)) (t : Finset ℕ)
    (B : Set (ℕ × ℕ × ℕ × Finset ℕ)) : Prop :=
  (∀ l, ∀ m, ∃ i, ∃ u, (l, m, i, u) ∈ B) ∧
  (∀ l, ∀ m, ∀ i, ∀ u, (l, m, i, u) ∈ B → ZFSet.pair (en m) (en i) ∈ e ∧ u ∈ Steps r t ∧
    ∃ d, Real V d ∧ IsCond H d (t ∪ u) ∧ d ⊆ r ∧ Col P D (en i) d) ∧
  ∀ G, Real V G → G ⊆ B → (∀ l, ∃ m, ∃ i, ∃ u, (l, m, i, u) ∈ G) →
    st {u | ∃ l, ∃ m, ∃ i, (l, m, i, u) ∈ G} ∈ H

private theorem hrow (he : e ∈ V) {m i : (ℕ → ZFSet.{u}) → ℕ} (hm : Term V m) (hi : Term V i) :
    DefinablePred V (fun ρ ↦ ZFSet.pair (en (m ρ)) (en (i ρ)) ∈ e) := by
  have h1 := DefTerm.en hm
  have h2 := DefTerm.en hi
  zfdef [h1, h2]

private theorem hcond (hH : H ∈ V) (hP : P ∈ V) {D : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hD : DefTerm V D) {r : (ℕ → ZFSet.{u}) → Set (Finset ℕ)} (hr : STerm V r)
    {t u : (ℕ → ZFSet.{u}) → Finset ℕ} (ht : Term V t) (hu : Term V u) {i : (ℕ → ZFSet.{u}) → ℕ}
    (hi : Term V i) : DefinablePred V (fun ρ ↦ ∃ d, Real V d ∧ IsCond H d (t ρ ∪ u ρ) ∧
      d ⊆ r ρ ∧ Col P (D ρ) (en (i ρ)) d) :=
  ex_real (.and (STerm.isCond hH (.ofDef (.var 0)) (.union ht.shift hu.shift)) (.and
    (STerm.subset (.ofDef (.var 0)) hr.shift) (definable_col hP hD.shift (.en hi.shift)
      (.ofDef (.var 0)))))

private theorem hquad {B : (ℕ → ZFSet.{u}) → Set (ℕ × ℕ × ℕ × Finset ℕ)} (hB : STerm V B)
    {l m i : (ℕ → ZFSet.{u}) → ℕ} {u : (ℕ → ZFSet.{u}) → Finset ℕ} (hl : Term V l)
    (hm : Term V m) (hi : Term V i) (hu : Term V u) :
    DefinablePred V (fun ρ ↦ (l ρ, m ρ, i ρ, u ρ) ∈ B ρ) :=
  Term.mem (.prodMk hl (.prodMk hm (.prodMk hi hu))) hB

/-- Being a set of such quadruples is definable. -/
theorem definable_selects (hH : H ∈ V) (hP : P ∈ V) (he : e ∈ V)
    {D : (ℕ → ZFSet.{u}) → ZFSet.{u}} (hD : DefTerm V D)
    {r : (ℕ → ZFSet.{u}) → Set (Finset ℕ)} (hr : STerm V r) {t : (ℕ → ZFSet.{u}) → Finset ℕ}
    (ht : Term V t) {B : (ℕ → ZFSet.{u}) → Set (ℕ × ℕ × ℕ × Finset ℕ)} (hB : STerm V B) :
    DefinablePred V (fun ρ ↦ Selects V H P e (D ρ) (r ρ) (t ρ) (B ρ)) := by
  have h0 {n : ℕ} : Term V (fun ρ ↦ de ℕ (ρ n)) := .ofDef (.var n)
  have hu {n : ℕ} : Term V (fun ρ ↦ de (Finset ℕ) (ρ n)) := .ofDef (.var n)
  refine .and ?_ (.and ?_ (all_real (.imp (STerm.subset (.ofDef (.var 0)) hB.shift) (.imp ?_ ?_))))
  · exact all_coded (all_coded (ex_coded (ex_coded (hquad
      hB.shift.shift.shift.shift h0 h0 h0 hu))))
  · exact all_coded (all_coded (all_coded (all_coded (.imp (hquad
      hB.shift.shift.shift.shift h0 h0 h0 hu) (.and (hrow he h0 h0)
        (.and (Term.mem hu (.steps hr.shift.shift.shift.shift ht.shift.shift.shift.shift))
          (hcond hH hP hD.shift.shift.shift.shift hr.shift.shift.shift.shift
            ht.shift.shift.shift.shift hu h0)))))))
  · exact all_coded (ex_coded (ex_coded (ex_coded (hquad
      (.ofDef (.var 4)) h0 h0 h0 hu))))
  · refine STerm.memFam (S := fun ρ ↦ {u | ∃ l, ∃ m, ∃ i, (l, m, i, u) ∈
      rd (ℕ × ℕ × ℕ × Finset ℕ) (ρ 0)}) ?_ hH
    exact ex_coded (ex_coded (ex_coded (hquad
      (.ofDef (.var 4)) h0 h0 h0 hu)))

/-- **Selection.** For each condition and each name of a set which meets all rows there is such a
set of quadruples. -/
theorem exists_selects (hH : Merging V H) (he : e ∈ V) (hD : D ∈ V)
    (hDt : SetTable (poset hH) e D) (hr : Real V r) (hrt : IsCond H r t) :
    ∃ B, Real V B ∧ Selects V H (poset hH).P e D r t B := by
  have hP := (poset hH).P_mem
  have h0 {n : ℕ} : Term V (fun ρ ↦ de ℕ (ρ n)) := .ofDef (.var n)
  have hu {n : ℕ} : Term V (fun ρ ↦ de (Finset ℕ) (ρ n)) := .ofDef (.var n)
  let S (m : ℕ) : Set (Finset ℕ) := {u | u ∈ Steps r t ∧ ∃ i : ℕ, ZFSet.pair (en m) (en i) ∈ e ∧
    ∃ d, Real V d ∧ IsCond H d (t ∪ u) ∧ d ⊆ r ∧ Col (poset hH).P D (en i) d}
  have hS {m : (ℕ → ZFSet.{u}) → ℕ} (hm : Term V m) : STerm V (fun ρ ↦ S (m ρ)) :=
    .and (Term.mem hu (.steps (.const hr) (.const t))) (ex_coded (.and (hrow he hm.shift.shift h0)
      (hcond hH.mem hP (.const hD) (.const hr) (.const t) hu h0)))
  have hSH (m : ℕ) : st (S m) ∈ H := by
    let O (d : Set (Finset ℕ)) : Prop :=
      ∃ i : ℕ, ZFSet.pair (en m) (en i) ∈ e ∧ Col (poset hH).P D (en i) d
    have hO : IsOpenSet V H O := by
      refine ⟨ex_coded (.and (hrow he (.const m) h0)
        (definable_col hP (.const hD) (.en h0) (.ofDef (.var 1)))), ?_⟩
      rintro q q' - ⟨i, hi, a, ha, hai, hqa⟩ hq - -
      exact ⟨i, hi, a, ha, hai, hq.trans hqa⟩
    have hd : DenseBelow V H O r := by
      intro q u hq hqu _
      obtain ⟨i, hi, hmi, a, ha, haq, hai⟩ := hDt _ (st_mem hq hqu) _ (en_mem_omega m)
      obtain ⟨d, w, hd, hdw, rfl⟩ := mem_poset.mp ha
      refine ⟨d, w, hd, hdw, st_subset_st.mp (le_iff.mp haq).2.2, de ℕ i, ?_, _, ha, ?_, ?_⟩
      · rwa [en_de hi]
      · rwa [en_de hi]
      · rw [rd_st]
    refine hH.up (hH.near hr hrt hO hd hrt.stem) (STerm.real (T := S m) (hS (.const m))) ?_
    rintro u ⟨h1, d, h2, h3, h4, i, h5, h6⟩
    exact ⟨h1, i, h5, d, h2, h3, h4, h6⟩
  obtain ⟨v, hv, hvS⟩ := hH.choose (R := {x : ℕ × Finset ℕ | x.2 ∈ S x.1}) (STerm.real
    (rel2 (R := fun (u : Finset ℕ) m ↦ u ∈ S m) (hS h0) (.snd (.ofDef (.var 0)))
      (.fst (.ofDef (.var 0))))) hSH
  let B : Set (ℕ × ℕ × ℕ × Finset ℕ) := {x | x.2.2.2 = v (x.2.1, x.1) ∧
    ZFSet.pair (en x.2.1) (en x.2.2.1) ∈ e ∧ ∃ d, Real V d ∧ IsCond H d (t ∪ x.2.2.2) ∧ d ⊆ r ∧
      Col (poset hH).P D (en x.2.2.1) d}
  have hB : Real V B := by
    refine STerm.real (T := B) ?_
    have h1 : Term V (fun ρ ↦ de (ℕ × ℕ × ℕ × Finset ℕ) (ρ 0)) := .ofDef (.var 0)
    exact .and (h1.snd.snd.snd.eq (hv.1.app (.prodMk h1.snd.fst h1.fst))) (.and
      (hrow he h1.snd.fst h1.snd.snd.fst) (hcond hH.mem hP (.const hD) (.const hr) (.const t)
        h1.snd.snd.snd h1.snd.snd.fst))
  refine ⟨B, hB, fun l m ↦ ?_, ?_, fun G hG hGB hGl ↦ ?_⟩
  · obtain ⟨-, i, h1, h2⟩ := hvS m l
    exact ⟨i, _, rfl, h1, h2⟩
  · rintro l m i u ⟨h1, h2, h3⟩
    obtain rfl : u = v (m, l) := h1
    exact ⟨h2, (hvS m l).1, h3⟩
  · obtain ⟨g, hg, hgs⟩ := exists_fn (N := V) (Q := fun l m ↦ ∃ i, ∃ u, (l, m, i, u) ∈ G)
      (ex_coded (ex_coded (hquad (.const hG) h0 h0 h0 hu))) hGl
    refine hH.up (hv.2 g hg) (STerm.real (T := {u | ∃ l, ∃ m, ∃ i, (l, m, i, u) ∈ G})
      (ex_coded (ex_coded (ex_coded (hquad (.const hG) h0 h0 h0 hu))))) ?_
    rintro u ⟨l, rfl⟩
    obtain ⟨i, u, h⟩ := hgs l
    obtain rfl : u = v (g l, l) := (hGB h).1
    exact ⟨l, _, i, h⟩

/-- Submodels with a suitable parameter contain such sets of quadruples, and the sets of
numbers occurring in them. -/
private theorem ev_selects (hH : Merging V H) (he : e ∈ V) : Ev V (fun N ↦ ∀ D r t, D ∈ N →
    D ⊆ ZFSet.prod (poset hH).P ZFSet.omega → SetTable (poset hH) e D → st r ∈ N → IsCond H r t →
      ∃ B, st B ∈ N ∧ Selects V H (poset hH).P e D r t B ∧
        ∀ l : ℕ, ZFSet.sep (fun i ↦ ∃ m, ∃ u, (l, m, de ℕ i, u) ∈ B) ZFSet.omega ∈ N) := by
  have hP := (poset hH).P_mem
  have hω := omega_mem (M := V)
  have hO := powersetIn_mem hω
  have hprod := prod_mem hP hω
  have h0 {n : ℕ} : Term V (fun ρ ↦ de ℕ (ρ n)) := .ofDef (.var n)
  obtain ⟨T, hT, h⟩ := code_sections (V := V) (domains := [powersetIn V (ZFSet.prod (poset hH).P
    ZFSet.omega), powersetIn V ZFSet.omega, ZFSet.omega]) hO (by
      simp [hO, powersetIn_mem hprod, hω])
    (R := fun ν ↦ Selects V H (poset hH).P e (ν 1) (rd (Finset ℕ) (ν 2)) (de (Finset ℕ) (ν 3))
      (rd (ℕ × ℕ × ℕ × Finset ℕ) (ν 0)))
    (definable_selects hH.mem hP he (.var 1) (.ofDef (.var 2)) (.ofDef (.var 3)) (.ofDef (.var 0)))
  obtain ⟨T', hT', h'⟩ := code_sections (V := V) (domains := [powersetIn V ZFSet.omega,
    ZFSet.omega]) hω (by simp [hO, hω])
    (R := fun ν ↦ ∃ m, ∃ u, (de ℕ (ν 2), m, de ℕ (ν 0), u) ∈ rd (ℕ × ℕ × ℕ × Finset ℕ) (ν 1))
    (ex_coded (ex_coded (hquad (.ofDef (.var 3)) h0 h0 h0 (.ofDef (.var 0)))))
  refine (Ev.and (V := V) (Φ := fun N ↦ T ∈ N) (Ψ := fun N ↦ T' ∈ N) (.mem hT) (.mem hT')).mono
    fun θ N hm ⟨hN, hN'⟩ D r t hD hDs hDt hr hrt ↦ ?_
  have hωN {a : ZFSet.{u}} (ha : a ∈ (ZFSet.omega : ZFSet.{u})) : a ∈ N :=
    elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hN⟩ ha
  have h1 := h θ N hm hN [D, st r, en t] (.cons ⟨hD, (mem_powersetIn hprod).mpr
    ⟨hm.trans hD, hDs⟩⟩ (.cons ⟨hr, (mem_powersetIn hω).mpr ⟨hm.trans hr, st_subset r⟩⟩
      (.cons ⟨hωN (en_mem_omega t), en_mem_omega t⟩ .nil)))
  obtain ⟨B, hB, hBs⟩ := exists_selects hH he (hm.trans hD) hDt (hm.trans hr) hrt
  obtain ⟨y, hyN, hy⟩ := hm.pick h1 ⟨st B, by
    rw [ZFSet.mem_sep, mem_powersetIn hω]
    refine ⟨⟨hB, st_subset B⟩, ?_⟩
    change Selects V H (poset hH).P e D (rd _ (st r)) (de (Finset ℕ) (en t)) (rd _ (st B))
    rwa [rd_st, rd_st, de_en]⟩
  obtain ⟨hyO, hy⟩ := ZFSet.mem_sep.mp hy
  change Selects V H (poset hH).P e D (rd _ (st r)) (de (Finset ℕ) (en t)) (rd _ y) at hy
  rw [rd_st, de_en] at hy
  have hyω := ((mem_powersetIn hω).mp hyO).2
  refine ⟨rd _ y, by rwa [st_rd hyω], hy, fun l ↦ ?_⟩
  have h2 := h' θ N hm hN' [y, en l] (.cons ⟨hyN, hyO⟩
    (.cons ⟨hωN (en_mem_omega l), en_mem_omega l⟩ .nil))
  convert h2 using 1
  ext i
  rw [ZFSet.mem_sep, ZFSet.mem_sep]
  change _ ↔ _ ∧ ∃ m, ∃ u, (de ℕ (en l), m, de ℕ i, u) ∈ rd (ℕ × ℕ × ℕ × Finset ℕ) y
  rw [de_en]

/-- **Preservation.** The forcing with trees of finite sets relative to a merging family preserves
the sets which meet the rows of any relation. -/
theorem poset_rowPreserving (hH : Merging V H) : RowPreserving V (poset hH) := by
  intro e
  by_cases hcount : IsCountableIn V (poset hH).P
  · exact rowPreserving_of_countable hcount e
  have hP := (poset hH).P_mem
  have hinj := CoherentTree.hasInjectionIn_omega_of_not_finite hP fun hf ↦
    hcount (CccPrecaliber.isCountableIn_of_finite hP hf)
  by_cases heV : e ∈ V
  swap
  · intro h1 h2 h3 h4 h5 _ _ h8
    exact (heV ((mem_heredCardLtIn h1 h2.1).mp (h5.2.2.1 h8)).1).elim
  obtain ⟨c, hc, h⟩ := (ev_pick_cond hH.mem (powersetIn_mem hP) (R := Under) definable_under).and
    (ev_selects hH heV)
  have hle := definable_le (poset hH)
  have key : ProperPreservation.RowPreservingOn V (poset hH) e ∅ := by
    refine ProperIteration.rowPreservingOn_of_param hinj hc
      fun θ N hm hcN hPN hlN heN _ K hK _ hit x hxN hx ↦ ?_
    obtain ⟨hpick, hsel⟩ := h θ N hm hcN
    have hNV := hm.elem.1
    have hωN := elemSubmodel_omega_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hPN⟩
    have hωN' {a : ZFSet.{u}} (ha : a ∈ (ZFSet.omega : ZFSet.{u})) : a ∈ N :=
      elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hPN⟩ ha
    obtain ⟨p, o, hp, hpo, rfl⟩ := mem_poset.mp hx
    obtain ⟨f, hf, hfn⟩ := hasSurjectionIn_of_hasInjectionIn hNV omega_mem hxN hm.elem.2.1
    have hfun := isFunction_of_isFunc hfn.1
    -- the requirements for the dense sets and for the named sets
    let Dense (E : ZFSet.{u}) : Prop := E ⊆ (poset hH).P ∧ ∀ x ∈ (poset hH).P, ∃ y ∈ E,
      (poset hH).Le y x
    let Req (s : ℕ) (E : ZFSet.{u}) (d : Set (Finset ℕ)) : Prop :=
      (s = 0 ∧ Dense E → Under E d) ∧
        (s ≠ 0 ∧ SetTable (poset hH) e E → ∃ i ∈ K, i ∈ ZFSet.omega ∧ Col (poset hH).P E i d)
    let F (j : ℕ) (d : Set (Finset ℕ)) : Prop := ∀ n ∈ (ZFSet.omega : ZFSet.{u}), ∀ E ∈ N,
      de ℕ n = j.unpair.1 → ZFSet.pair n E ∈ f → Req j.unpair.2 E d
    have hF : DefinablePred V (fun ρ ↦ F (de ℕ (ρ 0)) (rd (Finset ℕ) (ρ 1))) := by
      have h1 : DefinablePred V (fun ρ ↦ Under (ρ 0) (rd (Finset ℕ) (ρ 3))) :=
        (definable_under.reindex (fun | 0 => 0 | _ => 3)).of_iff fun _ _ ↦ Iff.rfl
      have h2 : DefinablePred V (fun ρ ↦ de ℕ (ρ 1) = (de ℕ (ρ 2)).unpair.1) :=
        (Term.ofDef (.var 1)).eq (.fst (.unpair (.ofDef (.var 2))))
      have h3 : DefinablePred V (fun ρ ↦ (de ℕ (ρ 2)).unpair.2 = 0) :=
        (Term.snd (.unpair (.ofDef (.var 2)))).eq (.const 0)
      have h4 : DefinablePred V (fun ρ ↦ Dense (ρ 0)) := by zfdef [hle]
      have h5 : DefinablePred V (fun ρ ↦ SetTable (poset hH) e (ρ 0)) := by
        unfold SetTable
        zfdef [hle]
      have h6 : DefinablePred V (fun ρ ↦ ∃ i ∈ K, i ∈ (ZFSet.omega : ZFSet.{u}) ∧
          Col (poset hH).P (ρ 0) i (rd (Finset ℕ) (ρ 3))) :=
        .bex' (.const hK) (.and (by zfdef) (definable_col hP (.var 1) (.var 0) (.ofDef (.var 4))))
      exact .ball' (.const omega_mem) (.ball' (.const hNV) (h2.imp (.imp (by zfdef)
        (.and ((h3.and h4).imp h1) ((h3.not.and h5).imp h6)))))
    have hF' (j : ℕ) : DefinablePred V (fun ρ ↦ F j (rd (Finset ℕ) (ρ 0))) :=
      (ex_coded (P := fun a ρ ↦ a = j ∧ F a (rd (Finset ℕ) (ρ 0)))
        (.and ((Term.ofDef (.var 0)).eq (.const j)) hF)).of_iff fun ρ _ ↦ by
          constructor
          · rintro ⟨a, h1, h2⟩
            rwa [← h1]
          · exact fun h ↦ ⟨j, rfl, h⟩
    obtain ⟨q, hq, hqo, hqp, hfus⟩ := exists_fusion_model hH hm hxN hpo hF fun r t j hr hrt _ ↦ by
      have hrV : Real V r := hm.trans hr
      obtain ⟨E, hnE⟩ := hfn.1.2 _ (en_mem_omega j.unpair.1)
      have hE : E ∈ N := (ZFSet.pair_mem_prod.mp (hfn.1.1 hnE.1)).2
      have hEV := hm.trans hE
      have hFj {d : Set (Finset ℕ)} (h : Req j.unpair.2 E d) : F j d := fun n hn E' _ h1 h2 ↦ by
        rw [← en_de (α := ℕ) hn, h1] at h2
        rwa [hfun.2 _ _ _ h2 hnE.1]
      have hreal := real_stepsInto (t := t) hH.mem hNV hrV (hF' j)
      by_cases h1 : j.unpair.2 = 0 ∧ Dense E
      · -- a dense set
        have hopen : IsOpenSet V H (Under E) := ⟨by
          have h1 : DefinablePred V (fun ρ ↦ rd (Finset ℕ) (ρ 1) ⊆ rd (Finset ℕ) (ρ 0)) :=
            STerm.subset (.ofDef (.var 1)) (.ofDef (.var 0))
          unfold Under
          zfdef [h1], fun q r _ ⟨y, hy, h⟩ hrq _ _ ↦ ⟨y, hy, hrq.trans h⟩⟩
        have hdense : DenseBelow V H (Under E) r := fun q u hq hqu _ ↦ by
          obtain ⟨y, hy, hyq⟩ := h1.2.2 _ (st_mem hq hqu)
          obtain ⟨d, w, hd, hdw, rfl⟩ := mem_poset.mp (h1.2.1 hy)
          exact ⟨d, w, hd, hdw, st_subset_st.mp (le_iff.mp hyq).2.2, _, hy, by rw [rd_st]⟩
        refine hH.up (hH.near hrV hrt hopen hdense hrt.stem) hreal ?_
        rintro u ⟨hu, hd⟩
        obtain ⟨d, hd, h2, h3, h4⟩ := hpick E hE ((mem_powersetIn hP).mpr ⟨hEV, h1.2.1⟩) r _ hr hd
        exact ⟨hu, d, hd, h2, h3, hFj ⟨fun _ ↦ h4, fun h ↦ (h.1 h1.1).elim⟩⟩
      by_cases h2 : j.unpair.2 ≠ 0 ∧ SetTable (poset hH) e E
      · -- a named set
        let E' := ZFSet.sep (· ∈ E) (ZFSet.prod (poset hH).P ZFSet.omega)
        have hE' : E' ∈ N := elemSubmodel_sep_mem_of_pureDelta0 hm.mem hm.regular hm.omega
          hm.elem (ProperIteration.prod_mem_submodel hm hPN hωN) (PureDelta0.mem 0 1) [E]
          (by simpa) fun _ _ ↦ Iff.rfl
        have hE't : SetTable (poset hH) e E' := fun R hR m hm' ↦ by
          obtain ⟨i, hi, hmi, a, ha, haR, hai⟩ := h2.2 R hR m hm'
          exact ⟨i, hi, hmi, a, ha, haR, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hi⟩, hai⟩⟩
        obtain ⟨B, hB, ⟨hB1, hB2, hB3⟩, hBN⟩ := hsel E' r t hE' ZFSet.sep_subset hE't hr hrt
        have hKω {i : ZFSet.{u}} (hi : i ∈ (ZFSet.omega : ZFSet.{u})) : en (de ℕ i) = i := en_de hi
        let G : Set (ℕ × ℕ × ℕ × Finset ℕ) := {x | x ∈ B ∧ en x.2.2.1 ∈ K}
        have hG : Real V G := by
          refine STerm.real (T := G) (.and (Term.mem (.ofDef (.var 0)) (.const (hm.trans hB))) ?_)
          have h3 : DefTerm V (fun ρ ↦ en.{u} (de (ℕ × ℕ × ℕ × Finset ℕ) (ρ 0)).2.2.1) :=
            .en (.fst (.snd (.snd (.ofDef (.var 0)))))
          zfdef [h3]
        refine hH.up (hB3 G hG (fun _ h ↦ h.1) fun l ↦ ?_) hreal ?_
        · obtain ⟨i, hi, hiK⟩ := hit _ (hBN l) ⟨ZFSet.sep_subset, fun m hm' ↦ by
            obtain ⟨i, u, h3⟩ := hB1 l (de ℕ m)
            have h4 := (hB2 _ _ _ _ h3).1
            rw [hKω hm'] at h4
            exact ⟨en i, ZFSet.mem_sep.mpr ⟨en_mem_omega i, _, u, by rwa [de_en]⟩, h4⟩⟩
          obtain ⟨hi, m, u, h3⟩ := ZFSet.mem_sep.mp hi
          exact ⟨m, _, u, h3, by rwa [show en (de ℕ i) = i from hKω hi]⟩
        · rintro u ⟨l, m, i, h3, h4⟩
          obtain ⟨-, hu, d, hd, h5, h6, a, ha, hai, hda⟩ := hB2 _ _ _ _ h3
          have hcol : column (poset hH) E (en i) ∈ N := elemSubmodel_sep_mem_of_pureDelta0 hm.mem
            hm.regular hm.omega hm.elem hPN (PureDelta0.pair_mem 0 1 2) [en i, E]
            (by simp [hωN' (en_mem_omega i), hE]) fun _ _ ↦ Iff.rfl
          obtain ⟨d, h7, h8, h9, h10⟩ := hpick _ hcol ((mem_powersetIn hP).mpr
            ⟨hm.trans hcol, ZFSet.sep_subset⟩) r _ hr
              ⟨d, hd, h5, h6, under_column.mpr ⟨a, ha, (ZFSet.mem_sep.mp hai).2, hda⟩⟩
          exact ⟨hu, d, h7, h8, h9, hFj ⟨fun h ↦ (h2.1 h.1).elim, fun _ ↦
            ⟨_, h4, en_mem_omega i, under_column.mp h10⟩⟩⟩
      · -- no requirement
        refine hH.up (hrt.steps t hrt.stem) hreal fun u hu ↦ ⟨hu, ?_⟩
        obtain ⟨d, hd, h3, h4, -⟩ := hpick _ hPN ((mem_powersetIn hP).mpr ⟨hP, fun _ h ↦ h⟩) r
          (t ∪ u) hr ⟨above (t ∪ u) r, STerm.real (T := above _ r) (.above (.const _) (.const hrV)),
            hrt.above hu.2.2, above_subset, _, st_mem hrV hrt, by rw [rd_st]; exact above_subset⟩
        exact ⟨d, hd, h3, h4, hFj ⟨fun h ↦ (h1 h).elim, fun h ↦ (h2 h).elim⟩⟩
    -- every condition below the fusion meets each requirement
    have hmeet (s : ℕ) {E x : ZFSet.{u}} (hE : E ∈ N) (hx : (poset hH).Le x (st q)) :
        ∃ y, (poset hH).Le y x ∧ ∃ d v, st d ∈ N ∧ IsCond H d v ∧ (poset hH).Le y (st d) ∧
          Req s E d := by
      obtain ⟨hx, -, hxq⟩ := le_iff.mp hx
      obtain ⟨c, u, hc, hcu, rfl⟩ := mem_poset.mp hx
      obtain ⟨n, hn, hnE⟩ := hfn.2 E hE
      obtain ⟨t, ht, d, v, hd, hdv, -, hDd, hle⟩ :=
        hfus c u hcu (st_subset_st.mp hxq) (Nat.pair (de ℕ n) s)
      have hR := hDd n hn E hE (by simp) hnE
      rw [Nat.unpair_pair] at hR
      have hcV : Real V (above t c) := STerm.real (T := above t c) (.above (.const _) (.const hc))
      exact ⟨_, st_le hcV hc (hcu.above ht) hcu above_subset, d, v, hd, hdv,
        st_le hcV (hm.trans hd) (hcu.above ht) hdv hle, hR⟩
    refine ⟨_, st_le hq hp hqo hpo hqp, ⟨st_mem hq hqo, fun E hE hEP hEd x hx ↦ ?_⟩,
      fun D hD hDt x hx ↦ ?_⟩
    · obtain ⟨y, hyx, d, v, hd, hdv, hyd, hR⟩ := hmeet 0 hE hx
      obtain ⟨a, ha, hda⟩ := hR.1 ⟨rfl, hEP, fun x hx ↦ hEd x hx⟩
      obtain ⟨b, w, hb, hbw, rfl⟩ := mem_poset.mp (hEP ha)
      rw [rd_st] at hda
      obtain ⟨a, haN, ha'⟩ := hm.pick (hm.section_mem hE hlN hd) ⟨st b, ZFSet.mem_sep.mpr
        ⟨ha, st_le (hm.trans hd) hb hdv hbw hda⟩⟩
      obtain ⟨ha, hda⟩ := ZFSet.mem_sep.mp ha'
      exact ⟨a, ZFSet.mem_inter.mpr ⟨ha, haN⟩, y, hyx.mem_left, hyx, hyd.trans hda⟩
    · obtain ⟨y, hyx, d, v, hd, hdv, hyd, hR⟩ := hmeet 1 hD hx
      obtain ⟨i, hi, -, a, ha, hai, hda⟩ := hR.2 ⟨one_ne_zero, hDt⟩
      obtain ⟨b, w, hb, hbw, rfl⟩ := mem_poset.mp ha
      rw [rd_st] at hda
      exact ⟨_, ZFSet.mem_sep.mpr ⟨ha, i, hi, hai⟩, y, hyx.mem_left, hyx,
        hyd.trans (st_le (hm.trans hd) hb hdv hbw hda)⟩
  exact key.rowPreservingFor

end TopologyByExample.Forcing.MergeTree
