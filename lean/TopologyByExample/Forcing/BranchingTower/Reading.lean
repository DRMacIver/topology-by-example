/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BranchingTower.Step
public import TopologyByExample.Forcing.SouslinFree.Countable.Iterand
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import TopologyByExample.Forcing.BoundedQSet.Extend
import Mathlib.Order.Filter.Finite

/-!
# One reading of a table

Let the numbers `H` meet every set of the countable elementary submodel `N` which meets all rows of
a relation with finite rows. We show that every coding condition of `N` has an extension in `N`
which lies below a condition paired with a number in `H` by a given table of `N`, with prescribed
new values on the row of the tower at the height of `N`. The same holds simultaneously for all
values on a given finite set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.BranchingTower

open TransitiveModel PartitionForcing PPointLimit BoundedQSet RowHitting

/-- Each row of `E` is finite. -/
def FiniteRows (E : ZFSet.{u}) : Prop :=
  ∀ j : ℕ, ∃ n : ℕ, ∀ i : ℕ, ZFSet.pair (zfNat j) (zfNat i) ∈ E → i < n

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {C B A e Y E b p t l D H F j i m z z' θ N : ZFSet.{u}}

/-- The bound in a reading can be increased. -/
theorem Good.mono (h : Good C A B e E b p t l D m j i z) (hz : z ⊆ z') :
    Good C A B e E b p t l D m j i z' := by
  obtain ⟨r, hr, h, hf⟩ := h
  exact ⟨r, hr, h, fun k hk hzk ↦ hf k hk fun _ h ↦ hzk (hz h)⟩

/-- Recurrence in terms of natural numbers. -/
theorem recurs_iff : Recurs C A B e E b p t l D j i ↔
    ∃ᶠ m : ℕ in Filter.atTop, ∃ z ∈ ZFSet.omega.{u}, Good C A B e E b p t l D (zfNat m) j i z := by
  rw [Filter.frequently_atTop]
  constructor
  · intro h m
    obtain ⟨m', hm', hmm, h⟩ := h _ (zfNat_mem_omega m)
    obtain ⟨m', rfl⟩ := mem_omega_iff.mp hm'
    exact ⟨m', zfNat_subset_iff.mp hmm, h⟩
  · intro h m hm
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨m', hmm, h⟩ := h m
    exact ⟨_, zfNat_mem_omega m', zfNat_subset_iff.mpr hmm, h⟩

/-- Some number recurs in each finite row. -/
theorem exists_recurs (hE : FiniteRows E) (j : ℕ)
    (h : ∀ m : ℕ, ∃ i ∈ ZFSet.omega.{u}, ∃ z ∈ ZFSet.omega.{u},
      Good C A B e E b p t l D (zfNat m) (zfNat j) i z) :
    ∃ i : ℕ, ZFSet.pair (zfNat j) (zfNat i) ∈ E ∧
      Recurs C A B e E b p t l D (zfNat j) (zfNat i) := by
  obtain ⟨n, hn⟩ := hE j
  by_contra! hno
  have key : ∀ᶠ m : ℕ in Filter.atTop, ∀ i ∈ Finset.range n, ¬∃ z ∈ ZFSet.omega.{u},
      Good C A B e E b p t l D (zfNat m) (zfNat j) (zfNat i) z := by
    refine (Filter.eventually_all_finset _).mpr fun i _ ↦ ?_
    by_cases hi : ZFSet.pair (zfNat j) (zfNat i) ∈ E
    · exact Filter.not_frequently.mp fun h ↦ hno i hi (recurs_iff.mpr h)
    · exact .of_forall fun m ⟨_, _, r, _, h, _⟩ ↦ hi h.2.2.2.1
  obtain ⟨m, hm⟩ := key.exists
  obtain ⟨i, hi, z, hz, hg⟩ := h m
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
  have hiE : ZFSet.pair (zfNat j) (zfNat i) ∈ E := by
    obtain ⟨_, _, h, _⟩ := hg
    exact h.2.2.2.1
  exact hm i (Finset.mem_range.mpr (hn i hiE)) ⟨z, hz, hg⟩

/-- There are bounds for the readings which recur. -/
theorem exists_gap (hE : FiniteRows E) (x : ℕ) :
    ∃ z : ℕ, Gap C A B e E b p t l D (zfNat x) (zfNat z) := by
  have key : ∀ᶠ z : ℕ in Filter.atTop, ∀ j ∈ Finset.range (x + 1), ∀ i : ℕ,
      ZFSet.pair (zfNat j) (zfNat i) ∈ E → Recurs C A B e E b p t l D (zfNat j) (zfNat i) →
        ∃ m ∈ ZFSet.omega.{u}, zfNat x ∈ m ∧
          Good C A B e E b p t l D m (zfNat j) (zfNat i) (zfNat z) := by
    refine (Filter.eventually_all_finset _).mpr fun j _ ↦ ?_
    obtain ⟨n, hn⟩ := hE j
    have : ∀ᶠ z : ℕ in Filter.atTop, ∀ i ∈ Finset.range n,
        Recurs C A B e E b p t l D (zfNat j) (zfNat i) → ∃ m ∈ ZFSet.omega.{u}, zfNat x ∈ m ∧
          Good C A B e E b p t l D m (zfNat j) (zfNat i) (zfNat z) := by
      refine (Filter.eventually_all_finset _).mpr fun i _ ↦ ?_
      by_cases hr : Recurs C A B e E b p t l D (zfNat j) (zfNat i)
      · obtain ⟨m, hm, z, hz, hg⟩ := Filter.frequently_atTop.mp (recurs_iff.mp hr) (x + 1)
        obtain ⟨z, rfl⟩ := mem_omega_iff.mp hz
        filter_upwards [Filter.eventually_ge_atTop z] with z' hz' _
        exact ⟨_, zfNat_mem_omega m, zfNat_mem_iff.mpr (by omega),
          hg.mono (zfNat_subset_iff.mpr hz')⟩
      · exact .of_forall fun _ h ↦ (hr h).elim
    filter_upwards [this] with z hz i hi
    exact hz i (Finset.mem_range.mpr (hn i hi))
  obtain ⟨z, hz⟩ := key.exists
  refine ⟨z, fun j hj i hi hjE hr ↦ ?_⟩
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
  obtain ⟨j, hj, rfl⟩ := mem_zfNat_nat_iff.mp (show j ∈ zfNat (x + 1) from hj)
  exact hz j (Finset.mem_range.mpr (zfNat_mem_iff.mp hj)) i hjE hr

/-- What a submodel has to contain for the reading of the table `D`. -/
structure Data (V : Set ZFSet.{u}) [TransitiveModel V] (θ N B A e Y E p t l D : ZFSet.{u}) :
    Prop where
  model : Model V θ N
  closed : Closed V N (Cnd V B A e Y) A B e E
  finite : FiniteRows E
  cond : p ∈ Cnd V B A e Y
  condN : p ∈ N
  values : t ∈ powersetIn V ZFSet.omega.{u}
  valuesN : t ∈ N
  row : l ∈ aleph1In V
  rowN : l ∈ N
  sub : D ⊆ ZFSet.prod (Cnd V B A e Y) ZFSet.omega
  tableN : D ∈ N
  table : Table (Cnd V B A e Y) E D

variable (S : Setting V B A e Y)

include S

/-- A condition of the submodel has only finitely many values on the row of the tower at the height
of the submodel. -/
theorem eventually_free (hm : Model V θ N) (hcl : Closed V N (Cnd V B A e Y) A B e E)
    (hp : p ∈ Cnd V B A e Y) (hpN : p ∈ N) :
    ∀ᶠ k : ℕ in Filter.atTop, ZFSet.pair (Model.height V N) (zfNat k) ∈ B →
      Free e p (zfNat k) := by
  obtain ⟨i, hiN, hi⟩ := hm.pick (hcl.index [p] (.cons ⟨hpN, hp⟩ .nil)) (by
    obtain ⟨i, hi, h⟩ := (S.mem_iff.mp hp).2.2.2.2.1
    exact ⟨i, ZFSet.mem_sep.mpr ⟨hi, h⟩⟩)
  obtain ⟨hi1, hi⟩ := ZFSet.mem_sep.mp hi
  replace hi : Ev fun k ↦ ZFSet.pair i k ∈ B → Free e p k := hi
  filter_upwards [ev_iff.mp hi, ev_iff.mp (S.tower.1 _ hm.height_mem i
    (ZFSet.mem_inter.mpr ⟨hiN, hi1⟩))] with k h₁ h₂ h
  exact h₁ (h₂ h)

/-- One row of the tower avoids the domains of conditions for all readings. -/
private theorem exists_index (h : Data V θ N B A e Y E p t l D) (hEV : E ∈ V) :
    ∃ b ∈ aleph1In V, ∀ m ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u}, ∃ i ∈ ZFSet.omega.{u},
      ∃ z ∈ ZFSet.omega.{u}, Good (Cnd V B A e Y) A B e E b p t l D m j i z := by
  have h1 := aleph1In_mem (M := V)
  have hω := omega_mem (M := V)
  have hn1 : zfNat.{u} 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
  have hC := S.memC
  have hpV := trans hC h.cond
  have hlV := trans h1 h.row
  have hDV := h.model.trans h.tableN
  have htV := h.model.trans h.valuesN
  have hB := S.memB
  have hA := S.memA
  have hh := definable_has S.meme
  have hf := definable_free S.meme
  let R x b := ∀ m ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u}, x = ZFSet.pair m j →
    ∃ i ∈ ZFSet.omega.{u}, ∃ z ∈ ZFSet.omega.{u}, Good (Cnd V B A e Y) A B e E b p t l D m j i z
  have hR : Definable2 V R := by unfold R Good Reads Follows Ev; zfdef [hh, hf]
  have hfree {r : ZFSet.{u}} {b : ZFSet.{u}} (h : ∀ᶠ k : ℕ in Filter.atTop,
      ZFSet.pair b (zfNat k) ∈ B → Free e r (zfNat k)) :
      ∃ z : ℕ, ∀ k ∈ ZFSet.omega.{u}, zfNat z ⊆ k → ZFSet.pair b k ∈ B → Free e r k := by
    obtain ⟨z, hz⟩ := Filter.eventually_atTop.mp h
    refine ⟨z, fun k hk hzk ↦ ?_⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact hz k (zfNat_subset_iff.mp hzk)
  -- One reading.
  have hone (m : ℕ) {j} (hj : j ∈ ZFSet.omega.{u}) : ∃ b₀ ∈ aleph1In V, ∀ b ∈ aleph1In V,
      b₀ = b ∨ b₀ ∈ b → ∃ i ∈ ZFSet.omega.{u}, ∃ z ∈ ZFSet.omega.{u},
        Good (Cnd V B A e Y) A B e E b p t l D (zfNat m) j i z := by
    obtain ⟨q, hq, hqp, -, hqv⟩ := S.exists_fill h.cond (empty_mem V) htV m
    obtain ⟨i, hi, hji, a, ha, haq, hai⟩ := h.table q hq j hj
    obtain ⟨r, hr, hra, -, hrl⟩ := S.exists_decide ha (empty_mem V) h.row (m := 0)
      fun _ h ↦ (ZFSet.notMem_empty _ h).elim
    obtain ⟨b₀, hb₀, hb⟩ := (S.mem_iff.mp hr).2.2.2.2.1
    refine ⟨b₀, hb₀, fun b hb1 hbb ↦ ?_⟩
    obtain ⟨z, hz⟩ := hfree (S.index_mono hb1 hbb (ev_iff.mp hb))
    refine ⟨i, hi, _, zfNat_mem_omega z, r, hr, ⟨fun _ h ↦ hqp (haq (hra h)), fun k hk hkp ↦ ?_,
      ev_iff.mpr hrl, hji, a, ha, hra, hai⟩, hz⟩
    obtain ⟨h₁, h₂⟩ := hqv k hk (ZFSet.notMem_empty k) hkp
    exact ⟨fun h ↦ (h₁ h).mono fun _ h ↦ haq (hra h), fun h ↦ (h₂ h).mono fun _ h ↦ haq (hra h)⟩
  -- A common bound for the rows.
  let R' x b₀ := ∀ b ∈ aleph1In V, b₀ = b ∨ b₀ ∈ b → R x b
  have hR' : Definable2 V R' := by unfold R'; zfdef [hR]
  obtain ⟨α, hα, hb⟩ := exists_countable_bound (N := V) (prod_mem hω hω)
    hasInjectionIn_omega_prod_omega hR' fun x hx ↦ by
      obtain ⟨m, hm, j, hj, rfl⟩ := ZFSet.mem_prod.mp hx
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      obtain ⟨b₀, hb₀, h⟩ := hone m hj
      refine ⟨b₀, hb₀, fun b hb hbb m' _ j' _ he ↦ ?_⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h b hb hbb
  refine ⟨α, hα, fun m hm j hj ↦ ?_⟩
  obtain ⟨b₀, hb₀, h⟩ := hb _ (ZFSet.pair_mem_prod.mpr ⟨hm, hj⟩)
  exact h α hα (.inr hb₀) m hm j hj rfl

/-- **One reading.** A condition of the submodel can be extended in the submodel to a condition
below one that is paired in the table with a number in `H`, with prescribed new values on the row
of the tower at the height of the submodel. -/
theorem exists_reading (h : Data V θ N B A e Y E p t l D) (hEV : E ∈ V)
    (hit : ∀ W ∈ N, MeetsSet E W → ∃ i ∈ W, i ∈ H) :
    ∃ r ∈ N, r ∈ Cnd V B A e Y ∧ r ⊆ p ∧ Hit (Cnd V B A e Y ∩ N) D H r ∧
      (∀ᶠ k : ℕ in Filter.atTop, ZFSet.pair l (zfNat k) ∈ A → ¬Free e r (zfNat k)) ∧
      ∀ k : ℕ, ZFSet.pair (Model.height V N) (zfNat k) ∈ B → ¬Free e r (zfNat k) →
        Free e p (zfNat k) → Follows e r t (zfNat k) := by
  have hω := omega_mem (M := V)
  have hn1 : zfNat.{u} 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
  have hm := h.model
  have hC := S.memC
  have hδ := hm.height_mem
  have hωN {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) : n ∈ N := elemSubmodel_omega_subset hm.mem
    hm.regular hm.omega hm.elem.2.2 ⟨p, h.condN⟩ hn
  have hDP : D ∈ powersetIn V (ZFSet.prod (Cnd V B A e Y) ZFSet.omega) :=
    (mem_powersetIn (prod_mem hC hω)).mpr ⟨hm.trans h.tableN, h.sub⟩
  obtain ⟨b, hbN, hb⟩ := hm.pick (h.closed.first [p, t, l, D] (.cons ⟨h.condN, h.cond⟩ (.cons
    ⟨h.valuesN, h.values⟩ (.cons ⟨h.rowN, h.row⟩ (.cons ⟨h.tableN, hDP⟩ .nil))))) (by
      obtain ⟨b, hb, h⟩ := exists_index S h hEV
      exact ⟨b, ZFSet.mem_sep.mpr ⟨hb, h⟩⟩)
  obtain ⟨hb1, hb⟩ := ZFSet.mem_sep.mp hb
  replace hb : ∀ m ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u}, ∃ i ∈ ZFSet.omega.{u},
    ∃ z ∈ ZFSet.omega.{u}, Good (Cnd V B A e Y) A B e E b p t l D m j i z := hb
  -- A number in `H` which recurs.
  obtain ⟨i, hi, hiH⟩ := hit _ (h.closed.read [b, p, t, l, D] (.cons ⟨hbN, hb1⟩ (.cons
    ⟨h.condN, h.cond⟩ (.cons ⟨h.valuesN, h.values⟩ (.cons ⟨h.rowN, h.row⟩
      (.cons ⟨h.tableN, hDP⟩ .nil)))))) ⟨ZFSet.sep_subset, fun j hj ↦ by
        obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
        obtain ⟨i, hi, hr⟩ := exists_recurs h.finite j fun m ↦ hb _ (zfNat_mem_omega m) _ hj
        exact ⟨_, ZFSet.mem_sep.mpr ⟨zfNat_mem_omega i, _, hj, hi, hr⟩, hi⟩⟩
  obtain ⟨hiω, j, hj, hjE, hr⟩ := ZFSet.mem_sep.mp hi
  replace hjE : ZFSet.pair j i ∈ E := hjE
  replace hr : Recurs (Cnd V B A e Y) A B e E b p t l D j i := hr
  -- A row of the submodel with gaps longer than the bounds.
  obtain ⟨c, hcN, hc⟩ := hm.pick (h.closed.gap [b, p, t, l, D] (.cons ⟨hbN, hb1⟩ (.cons
    ⟨h.condN, h.cond⟩ (.cons ⟨h.valuesN, h.values⟩ (.cons ⟨h.rowN, h.row⟩
      (.cons ⟨h.tableN, hDP⟩ .nil)))))) (by
      have hbV := hm.trans hbN
      have hpV := hm.trans h.condN
      have hlV := hm.trans h.rowN
      have htV := hm.trans h.valuesN
      have hDV := hm.trans h.tableN
      have hA := S.memA
      have hB := S.memB
      have hh := definable_has S.meme
      have hf := definable_free S.meme
      obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable (P := fun x z ↦
        Gap (Cnd V B A e Y) A B e E b p t l D x z) hω hω
        (by unfold Gap Recurs Good Reads Follows Ev; zfdef [hh, hf])
        fun x hx ↦ by
          obtain ⟨x, rfl⟩ := mem_omega_iff.mp hx
          obtain ⟨z, hz⟩ := exists_gap h.finite x
          exact ⟨_, zfNat_mem_omega z, hz⟩
      obtain ⟨c, hc, n, hn, hcg⟩ := S.tower.2.2.2.2 g hg hgf
      refine ⟨c, ZFSet.mem_sep.mpr ⟨hc, n, hn, fun x hx hnx hxB ↦
        ⟨_, apply_mem_codomain hgf hx, hgs x hx, fun y hy hyB hxy ↦ ?_⟩⟩⟩
      exact (isOrdinal_omega.mem hy).isTransitive _ (hcg x hx hnx hxB y hy hyB hxy _
        (apply_mem_codomain hgf hx) (pair_apply_mem (isFunction_of_isFunc hgf)
          ((dom_eq_of_isFunc hgf).symm ▸ hx))))
  obtain ⟨hc1, hc⟩ := ZFSet.mem_sep.mp hc
  replace hc : Ev fun x ↦ ZFSet.pair c x ∈ B → ∃ z ∈ ZFSet.omega.{u},
    Gap (Cnd V B A e Y) A B e E b p t l D x z ∧
      ∀ y ∈ ZFSet.omega.{u}, ZFSet.pair c y ∈ B → x ∈ y → z ⊆ y := hc
  -- A point of the row at the height of the submodel.
  have hrow {i} (hiN : i ∈ N) (hi : i ∈ aleph1In V) :=
    ev_iff.mp (S.tower.1 _ hδ i (ZFSet.mem_inter.mpr ⟨hiN, hi⟩))
  obtain ⟨a, ha⟩ := Filter.eventually_atTop.mp ((hrow hbN hb1).and ((hrow hcN hc1).and
    ((ev_iff.mp (S.tower.2.1 _ hδ)).and (ev_iff.mp hc))))
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
  obtain ⟨x, hx, hax, hxA⟩ := S.tower.2.2.2.1 _ hδ _ (zfNat_mem_omega (max a j))
  obtain ⟨x, rfl⟩ := mem_omega_iff.mp hx
  have hax := zfNat_subset_iff.mp hax
  obtain ⟨-, hxc, hxB, hz⟩ := ha x (by omega)
  obtain ⟨z, hzω, hz, hgap⟩ := hz (hxc (hxB hxA))
  obtain ⟨m, hmω, hxm, r, hrC, hr⟩ := hz _ (show zfNat j ∈ zfNat (x + 1) from
    zfNat_mem_iff.mpr (by omega)) i hiω hjE hr
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hmω
  -- The reading can be done in the submodel.
  obtain ⟨r, hrN, hr⟩ := hm.pick (h.closed.cond [b, p, t, l, D, zfNat m, zfNat j, i, z] (.cons
    ⟨hbN, hb1⟩ (.cons ⟨h.condN, h.cond⟩ (.cons ⟨h.valuesN, h.values⟩ (.cons ⟨h.rowN, h.row⟩
      (.cons ⟨h.tableN, hDP⟩ (.cons ⟨hωN hmω, hmω⟩ (.cons ⟨hωN hj, hj⟩ (.cons ⟨hωN hiω, hiω⟩
        (.cons ⟨hωN hzω, hzω⟩ .nil)))))))))) ⟨r, ZFSet.mem_sep.mpr ⟨hrC, hr⟩⟩
  obtain ⟨hrC, hr⟩ := ZFSet.mem_sep.mp hr
  replace hr : Reads (Cnd V B A e Y) A B e E b p t l D (zfNat m) (zfNat j) i z r := hr
  obtain ⟨⟨hrp, hrt, hrl, -, d, hd, hrd, hdi⟩, hrz⟩ := hr
  obtain ⟨d, hdN, hd⟩ := hm.pick (h.closed.above [i, r, D] (.cons ⟨hωN hiω, hiω⟩ (.cons
    ⟨hrN, hrC⟩ (.cons ⟨h.tableN, hDP⟩ .nil)))) ⟨d, ZFSet.mem_sep.mpr ⟨hd, hdi, hrd⟩⟩
  obtain ⟨hd, hdi, hrd⟩ := ZFSet.mem_sep.mp hd
  refine ⟨r, hrN, hrC, hrp, ⟨i, hiH, d, ZFSet.mem_inter.mpr ⟨hd, hdN⟩, hdi, hrd⟩,
    ev_iff.mp hrl, fun k hkB hkr hkp ↦ ?_⟩
  refine hrt _ (zfNat_mem_iff.mpr ?_) hkp
  have hxm := zfNat_mem_iff.mp hxm
  by_contra hkm
  obtain ⟨h₁, h₂, -, -⟩ := ha k (by omega)
  exact hkr (hrz _ (zfNat_mem_omega k) (hgap _ (zfNat_mem_omega k) (h₂ hkB)
    (zfNat_mem_iff.mpr (by omega))) (h₁ hkB))

/-- **Reading for all values on a finite set.** The extension can be found so that it is free on a
given finite set `F` and all its extensions defined on `F` lie below conditions paired in the table
with numbers in `H`. -/
theorem exists_readings (h : Data V θ N B A e Y E p t l D) (hEV : E ∈ V)
    (hit : ∀ W ∈ N, MeetsSet E W → ∃ i ∈ W, i ∈ H) (hF : F ∈ V) {n : ℕ} (hFn : F ⊆ zfNat n)
    (hfree : ∀ k ∈ F, Free e p k) :
    ∃ r ∈ N, r ∈ Cnd V B A e Y ∧ r ⊆ p ∧ (∀ k ∈ F, Free e r k) ∧
      (∀ s ∈ Cnd V B A e Y, s ⊆ r → (∀ k ∈ F, ¬Free e s k) → Hit (Cnd V B A e Y ∩ N) D H s) ∧
      (∀ᶠ k : ℕ in Filter.atTop, ZFSet.pair l (zfNat k) ∈ A → ¬Free e r (zfNat k)) ∧
      ∀ k : ℕ, ZFSet.pair (Model.height V N) (zfNat k) ∈ B → ¬Free e r (zfNat k) →
        Free e p (zfNat k) → Follows e r t (zfNat k) := by
  have hω := omega_mem (M := V)
  have hm := h.model
  have hnV : zfNat.{u} n ∈ V := trans hω (zfNat_mem_omega n)
  have hFω {k} (hk : k ∈ F) : k ∈ ZFSet.omega :=
    isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) (hFn hk)
  have hfin {w : ZFSet.{u}} (hw : w ⊆ zfNat n) : w ∈ N := by
    refine hm.finite_mem h.condN (Set.encard_ne_top_iff.mp (ne_top_of_le_ne_top ?_ (size_mono hw)))
      fun z hz ↦ elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 ⟨p, h.condN⟩
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) (hw hz))
    rw [size_zfNat]; exact ENat.natCast_ne_top n
  have hsub {w : ZFSet.{u}} (hwV : w ∈ V) (hw : w ⊆ zfNat n) : w ∈ powersetIn V ZFSet.omega :=
    (mem_powersetIn hω).mpr ⟨hwV, fun k hk ↦
      isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) (hw hk)⟩
  let K : Set ZFSet.{u} := {v | v ∈ powersetIn V (zfNat.{u} n)}
  have hK : K.Finite := Set.encard_ne_top_iff.mp
    (ne_top_of_le_ne_top (ENat.natCast_ne_top _) (size_subsets (V := V) n))
  have key : ∀ K' ⊆ K, K'.Finite → ∃ r ∈ N, r ∈ Cnd V B A e Y ∧ r ⊆ p ∧ (∀ k ∈ F, Free e r k) ∧
      (∀ s ∈ Cnd V B A e Y, s ⊆ r → (∀ k ∈ F, ¬Free e s k) →
        ∀ v ∈ K', (∀ k ∈ F, k ∈ v ↔ Has e s k (zfNat 1)) → Hit (Cnd V B A e Y ∩ N) D H s) ∧
      (K'.Nonempty → ∀ᶠ k : ℕ in Filter.atTop, ZFSet.pair l (zfNat k) ∈ A →
        ¬Free e r (zfNat k)) ∧
      ∀ k : ℕ, ZFSet.pair (Model.height V N) (zfNat k) ∈ B → ¬Free e r (zfNat k) →
        Free e p (zfNat k) → Follows e r t (zfNat k) := by
    intro K' hK' hfin'
    induction K', hfin' using Set.Finite.induction_on with
    | empty => exact ⟨p, h.condN, h.cond, fun _ h ↦ h, hfree, fun _ _ _ _ v hv ↦ hv.elim,
        fun h ↦ (Set.not_nonempty_empty h).elim, fun k _ h h' ↦ (h h').elim⟩
    | @insert v K' _ _ ih =>
      obtain ⟨r, hrN, hr, hrp, hrF, hrH, -, hrt⟩ := ih fun _ h ↦ hK' (.inr h)
      obtain ⟨hvV, hvn⟩ := (mem_powersetIn hnV).mp (hK' (.inl rfl))
      -- Put the values of `v` on `F`.
      obtain ⟨r₀, hr₀N, hr₀⟩ := hm.pick (h.closed.put [r, F, v] (.cons ⟨hrN, hr⟩ (.cons
        ⟨hfin hFn, hsub hF hFn⟩ (.cons ⟨hfin hvn, hsub hvV hvn⟩ .nil)))) (by
          obtain ⟨r₀, h₀, h₁, h₂, h₃⟩ := S.exists_put hr hF hvV hFn hrF
          exact ⟨r₀, ZFSet.mem_sep.mpr ⟨h₀, h₁, h₂, h₃⟩⟩)
      obtain ⟨hr₀, hr₀r, hr₀f, hval⟩ := ZFSet.mem_sep.mp hr₀
      replace hr₀r : r₀ ⊆ r := hr₀r
      replace hr₀f : ∀ k ∈ ZFSet.omega.{u}, k ∉ F → Free e r k → Free e r₀ k := hr₀f
      replace hval : ∀ k ∈ F, (k ∈ v → Has e r₀ k (zfNat 1)) ∧ (k ∉ v → Has e r₀ k ∅) := hval
      -- Read the table.
      obtain ⟨r₁, hr₁N, hr₁, hr₁₀, hr₁H, hr₁l, hr₁t⟩ := exists_reading S
        { h with cond := hr₀, condN := hr₀N } hEV hit
      -- Remove the values on `F`.
      obtain ⟨r₂, hr₂N, hr₂⟩ := hm.pick (h.closed.drop [r₁, F] (.cons ⟨hr₁N, hr₁⟩ (.cons
        ⟨hfin hFn, hsub hF hFn⟩ .nil))) (by
          obtain ⟨r₂, h₀, h₁⟩ := S.exists_drop hr₁ hF
          exact ⟨r₂, ZFSet.mem_sep.mpr ⟨h₀, h₁⟩⟩)
      obtain ⟨hr₂, hhas⟩ := ZFSet.mem_sep.mp hr₂
      replace hhas : ∀ k ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
        Has e r₂ k b ↔ Has e r₁ k b ∧ k ∉ F := hhas
      have hr₂r : r₂ ⊆ r := S.subset hr₂ hr fun k hk b hb hh ↦ (hhas k hk b hb).mpr
        ⟨hh.mono fun _ h ↦ hr₀r (hr₁₀ h), fun hkF ↦ hrF k hkF b hb hh⟩
      have hr₂F : ∀ k ∈ F, Free e r₂ k := fun k hk b hb hh ↦ ((hhas k (hFω hk) b hb).mp hh).2 hk
      have hdef {k} (hk : k ∈ ZFSet.omega.{u}) (hkF : k ∉ F) (hf : ¬Free e r₁ k) :
          ¬Free e r₂ k := by
        rcases not_free.mp hf with hh | hh
        · exact not_free.mpr (.inl ((hhas k hk _ empty_mem_zfNat_two).mpr ⟨hh, hkF⟩))
        · exact not_free.mpr (.inr ((hhas k hk _ zfNat_one_mem_two).mpr ⟨hh, hkF⟩))
      refine ⟨r₂, hr₂N, hr₂, fun _ h ↦ hrp (hr₂r h), hr₂F, fun s hs hsr hsF v' hv' hvs ↦ ?_,
        fun _ ↦ ?_, fun k hkB hkr hkp ↦ ?_⟩
      · rcases hv' with rfl | hv'
        · have hs₁ : s ⊆ r₁ := S.subset hs hr₁ fun k hk b hb hh ↦ by
            by_cases hkF : k ∈ F
            · by_cases hkv : k ∈ v'
              · have h1 := ((hval k hkF).1 hkv).mono hr₁₀
                rcases mem_zfNat_two_iff.mp hb with rfl | rfl
                · exact (S.single hr₁ hk hh h1).elim
                · exact (hvs k hkF).mp hkv
              · have h0 := ((hval k hkF).2 hkv).mono hr₁₀
                rcases mem_zfNat_two_iff.mp hb with rfl | rfl
                · exact (not_free.mp (hsF k hkF)).resolve_right fun h ↦ hkv ((hvs k hkF).mpr h)
                · exact (S.single hr₁ hk h0 hh).elim
            · exact ((hhas k hk b hb).mpr ⟨hh, hkF⟩).mono hsr
          obtain ⟨i, hi, a, ha, hai, hra⟩ := hr₁H
          exact ⟨i, hi, a, ha, hai, fun _ h ↦ hra (hs₁ h)⟩
        · exact hrH s hs (fun _ h ↦ hr₂r (hsr h)) hsF v' hv' hvs
      · filter_upwards [hr₁l, Filter.eventually_ge_atTop n] with k hk hnk hkA
        exact hdef (zfNat_mem_omega k)
          (fun hkF ↦ not_lt.mpr hnk (zfNat_mem_iff.mp (hFn hkF))) (hk hkA)
      · by_cases hkf : Free e r (zfNat k)
        · have hkω := zfNat_mem_omega.{u} k
          have hkF : zfNat k ∉ F := fun h ↦ hkr (hr₂F _ h)
          have hk₁ : ¬Free e r₁ (zfNat k) := fun hf ↦ hkr fun b hb hh ↦
            hf b hb ((hhas _ hkω b hb).mp hh).1
          obtain ⟨h₁, h₀⟩ := hr₁t k hkB hk₁ (hr₀f _ hkω hkF hkf)
          exact ⟨fun h ↦ (hhas _ hkω _ zfNat_one_mem_two).mpr ⟨h₁ h, hkF⟩,
            fun h ↦ (hhas _ hkω _ empty_mem_zfNat_two).mpr ⟨h₀ h, hkF⟩⟩
        · obtain ⟨h₁, h₀⟩ := hrt k hkB hkf hkp
          exact ⟨fun h ↦ (h₁ h).mono hr₂r, fun h ↦ (h₀ h).mono hr₂r⟩
  obtain ⟨r, hrN, hr, hrp, hrF, hrH, hrl, hrt⟩ := key K (fun _ h ↦ h) hK
  refine ⟨r, hrN, hr, hrp, hrF, fun s hs hsr hsF ↦ ?_, hrl ⟨∅, ?_⟩, hrt⟩
  · have hsV := trans S.memC hs
    have h1 : zfNat.{u} 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
    have hhas := definable_has S.meme
    exact hrH s hs hsr hsF (ZFSet.sep (fun k ↦ Has e s k (zfNat 1)) (zfNat n))
      ((mem_powersetIn hnV).mpr ⟨sep_mem_of_definable (by zfdef [hhas]) hnV, ZFSet.sep_subset⟩)
      fun k hk ↦ ZFSet.mem_sep.trans (and_iff_right (hFn hk))
  · exact (mem_powersetIn hnV).mpr ⟨empty_mem V, ZFSet.empty_subset _⟩

end TopologyByExample.Forcing.BranchingTower
