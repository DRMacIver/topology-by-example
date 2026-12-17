/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import Mathlib.Data.ENat.Lattice
public import Mathlib.Data.Nat.Cast.Order.Basic
public import Mathlib.Data.Set.Countable
public import Mathlib.Order.Filter.AtTopBot.Basic
public import Mathlib.Order.Filter.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import PalomarProof.Infinitary.All

/-!
# `VaughtConjecture.Layer015`

DAG-level consolidated bundle of 6 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.CountableCover
section _Consolidated_001

/-! # Countability from an overlapping cover by subsingleton conditions

The descriptions need not form a partition or a canonical invariant. Choosing any covering
description gives an injection into the countable index type. No model theory is used.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.CountableCover

/-- Countably many conditions, each met by at most one member of a family and jointly
covering it, make the family countable. -/
theorem countable_of_cover {ι κ : Type*} [Countable κ] (P : κ → ι → Prop)
    (hsub : ∀ c i j, P c i → P c j → i = j) (hcover : ∀ i, ∃ c, P c i) : Countable ι := by
  choose c hc using hcover
  refine Function.Injective.countable (f := c) fun i j h => hsub (c i) i j (hc i) ?_
  rw [h]
  exact hc j

end VaughtConjecture.CountableCover

end

end _Consolidated_001

-- Source: VaughtConjecture.DirectedNat
section _Consolidated_002

/-! # Stabilization of directed natural-valued observations

These elementary order/filter facts have no model-theoretic hypotheses. A monotone
natural-valued observation on a nonempty directed preorder either attains a maximum and
is eventually constant, or tends to infinity. Finite synchronization is filter intersection.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.DirectedNat

open Filter

variable {D : Type*} [Preorder D] [Nonempty D] [IsDirectedOrder D]
  {f : D → ℕ}

/-- A bounded monotone observation attains its eventual constant value. -/
theorem eventually_eq_of_bddAbove (hf : Monotone f) (hb : BddAbove (Set.range f)) :
    ∃ i : D, ∀ᶠ j in atTop, f j = f i := by
  obtain ⟨i, hi⟩ := Nat.sSup_mem (Set.range_nonempty f) hb
  refine ⟨i, eventually_atTop.mpr ⟨i, fun j hij => ?_⟩⟩
  exact le_antisymm ((le_csSup hb ⟨j, rfl⟩).trans_eq hi.symm) (hf hij)

/-- Cofinal occurrences of one value of a monotone observation are eventual constancy. -/
theorem frequently_eq_iff_eventually_eq (hf : Monotone f) (k : ℕ) :
    (∃ᶠ i in atTop, f i = k) ↔ ∀ᶠ i in atTop, f i = k := by
  constructor
  · intro h
    obtain ⟨i, _, hi⟩ := frequently_atTop.mp h (Classical.arbitrary D)
    refine eventually_atTop.mpr ⟨i, fun j hij => ?_⟩
    obtain ⟨l, hjl, hl⟩ := frequently_atTop.mp h j
    exact le_antisymm (hl ▸ hf hjl) (hi ▸ hf hij)
  · exact Eventually.frequently

/-- The bounded/unbounded dichotomy for monotone natural-valued observations. -/
theorem eventually_constant_or_tendsto (hf : Monotone f) :
    (∃ k : ℕ, ∀ᶠ i in atTop, f i = k) ∨ Tendsto f atTop atTop := by
  by_cases hb : BddAbove (Set.range f)
  · obtain ⟨i, hi⟩ := eventually_eq_of_bddAbove hf hb
    exact Or.inl ⟨f i, hi⟩
  · right
    apply hf.tendsto_atTop_atTop_iff.mpr
    intro k
    by_contra h
    push Not at h
    exact hb ⟨k, by rintro _ ⟨i, rfl⟩; exact (h i).le⟩

/-- Finitely many eventual requirements hold on a common tail above any chosen base. -/
theorem synchronize {ι : Type*} [Finite ι] (P : ι → D → Prop)
    (hP : ∀ i, ∀ᶠ d in atTop, P i d) (base : D) :
    ∃ d, base ≤ d ∧ ∀ e, d ≤ e → ∀ i, P i e := by
  obtain ⟨d, hd⟩ := eventually_atTop.mp (Filter.eventually_all.mpr hP)
  obtain ⟨e, hbe, hde⟩ := exists_ge_ge base d
  exact ⟨e, hbe, fun e' he' => hd e' (hde.trans he')⟩

end VaughtConjecture.DirectedNat

end

end _Consolidated_002

-- Source: VaughtConjecture.InfinitaryRelabel
section _Consolidated_003

/-! # Relabelling free variables in infinitary formulas

General syntax, satisfaction, and quantifier-rank transport, independent of the
Knight comparison construction. Extracted unchanged from `Knight/SentenceAgreement`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language.BoundedFormulaInf

universe u v u' u'' uι w

variable {L : Language.{u, v}} {ι : Type uι} {α : Type u'} {β : Type u''}

/-- Relabelling the free variables of an infinitary formula along `g : α → β`. -/
def relabelFree (g : α → β) : ∀ {n : ℕ}, L.BoundedFormulaInf ι α n → L.BoundedFormulaInf ι β n
  | _, .falsum => .falsum
  | _, .equal t₁ t₂ => .equal (t₁.relabel (Sum.map g id)) (t₂.relabel (Sum.map g id))
  | _, .rel R ts => .rel R fun i => (ts i).relabel (Sum.map g id)
  | _, .imp φ ψ => .imp (relabelFree g φ) (relabelFree g ψ)
  | _, .all φ => .all (relabelFree g φ)
  | _, .iSup φs => .iSup fun i => relabelFree g (φs i)
  | _, .iInf φs => .iInf fun i => relabelFree g (φs i)

variable {M : Type w} [L.Structure M]

/-- Relabelling free variables is realized along the composite valuation. -/
theorem realize_relabelFree (g : α → β) :
    ∀ {n : ℕ} (φ : L.BoundedFormulaInf ι α n) (v : β → M) (xs : Fin n → M),
      (relabelFree g φ).Realize v xs ↔ φ.Realize (v ∘ g) xs := by
  intro n φ
  induction φ with
  | falsum => intro v xs; exact Iff.rfl
  | equal t₁ t₂ =>
    intro v xs
    change (t₁.relabel (Sum.map g id)).realize (Sum.elim v xs) =
        (t₂.relabel (Sum.map g id)).realize (Sum.elim v xs) ↔
      t₁.realize (Sum.elim (v ∘ g) xs) = t₂.realize (Sum.elim (v ∘ g) xs)
    rw [Term.realize_relabel, Term.realize_relabel, Sum.elim_comp_map]
    rfl
  | rel R ts =>
    intro v xs
    change Structure.RelMap R (fun i => ((ts i).relabel (Sum.map g id)).realize (Sum.elim v xs)) ↔
      Structure.RelMap R fun i => (ts i).realize (Sum.elim (v ∘ g) xs)
    simp only [Term.realize_relabel, Sum.elim_comp_map]
    rfl
  | imp φ ψ ihφ ihψ =>
    intro v xs
    exact imp_congr (ihφ v xs) (ihψ v xs)
  | all φ ih =>
    intro v xs
    exact forall_congr' fun y => ih v (Fin.snoc xs y)
  | iSup φs ih =>
    intro v xs
    exact exists_congr fun i => ih i v xs
  | iInf φs ih =>
    intro v xs
    exact forall_congr' fun i => ih i v xs

/-- Relabelling free variables preserves the quantifier rank. -/
theorem qrank_relabelFree (g : α → β) :
    ∀ {n : ℕ} (φ : L.BoundedFormulaInf ι α n), (relabelFree g φ).qrank = φ.qrank := by
  intro n φ
  induction φ with
  | falsum => rfl
  | equal t₁ t₂ => rfl
  | rel R ts => rfl
  | imp φ ψ ihφ ihψ =>
    change max (relabelFree g φ).qrank (relabelFree g ψ).qrank = max φ.qrank ψ.qrank
    rw [ihφ, ihψ]
  | all φ ih =>
    change Order.succ (relabelFree g φ).qrank = Order.succ φ.qrank
    rw [ih]
  | iSup φs ih =>
    change (⨆ i, (relabelFree g (φs i)).qrank) = ⨆ i, (φs i).qrank
    exact iSup_congr ih
  | iInf φs ih =>
    change (⨆ i, (relabelFree g (φs i)).qrank) = ⨆ i, (φs i).qrank
    exact iSup_congr ih

end FirstOrder.Language.BoundedFormulaInf

end

end _Consolidated_003

-- Source: VaughtConjecture.JumpClosedCore
section _Consolidated_004

/-! # The topology-free combinatorial core of finite-vector jumps

A jump keeps coordinates at most its natural cutoff and sends the others to
top. Finite-coordinate agreement and escape above one cutoff suffice to
reconstruct a completed vector. These APIs retain their original namespace,
statements, and proofs from `JumpClosed`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.JumpClosed

open Filter

variable {I : Type*}

/-- The jump at `K` of a band vector: coordinates at most `K` stay, the others escape to `⊤`. -/
def jump (K : ℕ) (u : I → ℕ∞) : I → ℕ∞ := fun i => if u i ≤ K then u i else ⊤

/-- A vector is `K`-approximated by `u` when `u` agrees with it at its finite coordinates and
strictly exceeds `K` at its infinite ones. -/
def Approximates (K : ℕ) (u r : I → ℕ∞) : Prop :=
  ∀ i, (r i ≠ ⊤ → u i = r i) ∧ (r i = ⊤ → (K : ℕ∞) < u i)

/-- The jump at `K` of a `K`-approximation is the vector itself, once `K` bounds its finite
coordinates. -/
theorem jump_eq_of_approximates {K : ℕ} {u r : I → ℕ∞} (h : Approximates K u r)
    (hK : ∀ i, r i ≠ ⊤ → r i ≤ K) : jump K u = r := by
  funext i
  obtain ⟨h1, h2⟩ := h i
  by_cases hr : r i = ⊤
  · exact (ite_eq_right (not_le.mpr (h2 hr))).trans hr.symm
  · exact (ite_eq_left ((h1 hr).symm ▸ hK i hr)).trans (h1 hr)

variable [Finite I] {A : Set (I → ℕ∞)}

/-- **The combinatorial core**: if a set is closed under the jump at every sufficiently large
threshold, it contains every vector that has a `K`-approximation in it for every `K`. -/
theorem mem_of_approximates (hA : ∀ᶠ K : ℕ in atTop, ∀ u ∈ A, jump K u ∈ A) {r : I → ℕ∞}
    (hr : ∀ K : ℕ, ∃ u ∈ A, Approximates K u r) : r ∈ A := by
  have := Fintype.ofFinite I
  let B : ℕ := Finset.univ.sup fun i => (r i).toNat
  obtain ⟨K, hjump, hBK⟩ := (hA.and (eventually_ge_atTop B)).exists
  obtain ⟨u, hu, hur⟩ := hr K
  refine jump_eq_of_approximates hur (fun i hi => ?_) ▸ hjump u hu
  rw [← ENat.natCast_toNat hi]
  exact Nat.cast_le.mpr ((Finset.le_sup (f := fun i => (r i).toNat) (Finset.mem_univ i)).trans hBK)

omit [Finite I] in
/-- Every vector `K`-approximates itself. -/
theorem approximates_self (K : ℕ) (r : I → ℕ∞) : Approximates K r r :=
  fun _ => ⟨fun _ => rfl, fun h => h ▸ ENat.natCast_lt_top K⟩

end VaughtConjecture.JumpClosed

end

end _Consolidated_004

-- Source: VaughtConjecture.DirectedFiniteJump
section _Consolidated_005

/-! # Finite jumps reconstruct directed natural-vector suprema

Monotone natural observations on a nonempty directed preorder attain each
finite completed coordinate on a tail and escape every finite cutoff at each
infinite coordinate. Finitely many such requirements synchronize. One cutoff
beyond every finite completed coordinate therefore reconstructs the whole
completed vector by jumping observations on a common tail.

Coordinates may be empty; index and coordinate universes are independent.
There is no countability hypothesis, topology, or project stable machinery.
The cutoff is fixed before the base index is chosen, but the witness index
may depend on that base. An arbitrary jump-preserved predicate consequently
passes from all finite observations to their completed vector.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.DirectedFiniteJump

open Filter JumpClosed

universe u v

variable {I : Type u} [Preorder I] [Nonempty I] [IsDirectedOrder I]
  {J : Type v} [Finite J]

omit [IsDirectedOrder I] in
private theorem eventually_approximates_coordinate (f : I → ℕ) (hf : Monotone f) (K : ℕ) :
    ∀ᶠ i in atTop,
      ((⨆ a, (f a : ℕ∞)) ≠ ⊤ → (f i : ℕ∞) = ⨆ a, (f a : ℕ∞)) ∧
      ((⨆ a, (f a : ℕ∞)) = ⊤ → (K : ℕ∞) < f i) := by
  by_cases hr : (⨆ a, (f a : ℕ∞)) = ⊤
  · obtain ⟨a, ha⟩ := lt_iSup_iff.mp (hr ▸ ENat.natCast_lt_top K)
    filter_upwards [eventually_ge_atTop a] with i hai
    exact ⟨fun h => (h hr).elim,
      fun _ => ha.trans_le (ENat.natCast_le_natCast.mpr (hf hai))⟩
  · obtain ⟨a, ha⟩ := ENat.exists_eq_iSup_of_lt_top (lt_top_iff_ne_top.mpr hr)
    filter_upwards [eventually_ge_atTop a] with i hai
    exact ⟨fun _ => le_antisymm (le_iSup (fun a => (f a : ℕ∞)) i)
      (ha ▸ ENat.natCast_le_natCast.mpr (hf hai)), fun h => (hr h).elim⟩

/-- Above any base, all finite-coordinate attainments and infinite-coordinate
escapes hold together on one common tail. -/
theorem exists_approximates_iSup_above (f : J → I → ℕ) (hf : ∀ j, Monotone (f j))
    (K : ℕ) (base : I) :
    ∃ i : I, base ≤ i ∧ ∀ a, i ≤ a →
      Approximates K (fun j => (f j a : ℕ∞)) (fun j => ⨆ b, (f j b : ℕ∞)) :=
  DirectedNat.synchronize _ (fun j => eventually_approximates_coordinate (f j) (hf j) K) base

/-- One sufficiently large cutoff reconstructs the completed vector on a
tail. The cutoff bounds every finite completed coordinate simultaneously. -/
theorem exists_eventually_jump_eq_iSup (f : J → I → ℕ) (hf : ∀ j, Monotone (f j))
    (K0 : ℕ) :
    ∃ K : ℕ, K0 ≤ K ∧ ∀ᶠ i in atTop,
      jump K (fun j => (f j i : ℕ∞)) = (fun j => ⨆ a, (f j a : ℕ∞)) := by
  classical
  let := Fintype.ofFinite J
  let r : J → ℕ∞ := fun j => ⨆ a, (f j a : ℕ∞)
  let B : ℕ := Finset.univ.sup fun j => (r j).toNat
  let K : ℕ := max K0 B
  have hK : ∀ j, r j ≠ ⊤ → r j ≤ K := by
    intro j hj
    rw [← ENat.natCast_toNat hj]
    exact ENat.natCast_le_natCast.mpr
      ((Finset.le_sup (f := fun j => (r j).toNat) (Finset.mem_univ j)).trans (le_max_right K0 B))
  obtain ⟨i, _, hi⟩ := exists_approximates_iSup_above f hf K (Classical.arbitrary I)
  exact ⟨K, le_max_left K0 B,
    eventually_atTop.mpr ⟨i, fun a hia => jump_eq_of_approximates (hi a hia) hK⟩⟩

/-- The cutoff is independent of the requested base index; the reconstructing
finite observation can always be chosen above that base. -/
theorem exists_jump_eq_iSup_above (f : J → I → ℕ) (hf : ∀ j, Monotone (f j)) (K0 : ℕ) :
    ∃ K : ℕ, K0 ≤ K ∧ ∀ i0 : I, ∃ i : I, i0 ≤ i ∧
      jump K (fun j => (f j i : ℕ∞)) = (fun j => ⨆ a, (f j a : ℕ∞)) := by
  obtain ⟨K, hK, h⟩ := exists_eventually_jump_eq_iSup f hf K0
  obtain ⟨base, hbase⟩ := eventually_atTop.mp h
  refine ⟨K, hK, fun i0 => ?_⟩
  obtain ⟨i, hi0, hi⟩ := exists_ge_ge i0 base
  exact ⟨i, hi0, hbase i hi⟩

/-- A predicate preserved by every jump above `K0` passes from all finite
observations to the completed vector. No topological closedness is assumed. -/
theorem predicate_iSup_of_jump (f : J → I → ℕ) (hf : ∀ j, Monotone (f j)) (K0 : ℕ)
    (P : (J → ℕ∞) → Prop)
    (hjump : ∀ K : ℕ, K0 ≤ K → ∀ z : J → ℕ∞, P z → P (jump K z))
    (hfinite : ∀ i : I, P (fun j => (f j i : ℕ∞))) :
    P (fun j => ⨆ i, (f j i : ℕ∞)) := by
  obtain ⟨K, hK, h⟩ := exists_jump_eq_iSup_above f hf K0
  obtain ⟨i, _, hi⟩ := h (Classical.arbitrary I)
  rw [← hi]
  exact hjump K hK _ (hfinite i)

end VaughtConjecture.DirectedFiniteJump

end

end _Consolidated_005

-- Source: VaughtConjecture.TypeTower.Slot
section _Consolidated_006

/-! # Finite-tuple slots and the disjoint-band injection

The proof that Knight's top system `S^{ω₁}` has no countable model uses only
two facts, neither specific to Knight's cells:

* a carrier `M` has only `max ℵ₀ #M` *slots* — pairs of an injective finite
  tuple and a countable amount of per-tuple data (a cell of the realized type);
* if pairwise disjoint value bands `band j` (`j : J`) each require a witnessing
  slot whose value lies in that band, the witnesses are distinct, so `#J ≤ #slots`.

Together: `#J ≤ max ℵ₀ #M`.  At level `ω₁` Uniformity supplies `ℵ₁` disjoint bands,
so every model is uncountable (no separate infinitude argument is needed).
(Knight-VC analogue: the level-specific
no-countable-top theorem; see `docs/DESIGN.md`, experiment A1.)

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture

open Cardinal

universe u v w w'

/-- Distinct pairwise-disjoint bands have distinct witnesses. -/
theorem injective_witness_of_pairwise_disjoint {J S V : Type*} {band : J → Set V}
    (hdisj : Pairwise fun i j => Disjoint (band i) (band j)) {value : S → V} {w : J → S}
    (hw : ∀ j, value (w j) ∈ band j) : Function.Injective w := by
  intro i j hij
  by_contra hne
  have hi : value (w i) ∈ band i := hw i
  have hj : value (w i) ∈ band j := hij ▸ hw j
  exact Set.disjoint_left.mp (hdisj hne) hi hj

/-- A family of pairwise-disjoint bands, each realized by a witness, injects into the witnesses. -/
theorem lift_mk_le_of_pairwise_disjoint_bands {J : Type u} {S : Type v} {V : Type w}
    {band : J → Set V} (hdisj : Pairwise fun i j => Disjoint (band i) (band j))
    {value : S → V} {w : J → S} (hw : ∀ j, value (w j) ∈ band j) :
    lift.{v} #J ≤ lift.{u} #S :=
  lift_mk_le'.mpr ⟨⟨w, injective_witness_of_pairwise_disjoint hdisj hw⟩⟩

/-- A carrier `M` has at most `max ℵ₀ #M` injective `n`-tuples. -/
theorem mk_embedding_fin_le (M : Type u) (n : ℕ) : #(Fin n ↪ M) ≤ max ℵ₀ #M := by
  rcases lt_or_ge #M ℵ₀ with hM | hM
  · have : Finite M := lt_aleph0_iff_finite.mp hM
    exact (lt_aleph0_of_finite _).le.trans (le_max_left _ _)
  · calc #(Fin n ↪ M) ≤ #(Fin n → M) := mk_embedding_le_arrow _ _
      _ = #M ^ (n : Cardinal) := by simp
      _ ≤ #M := pow_le hM (lt_aleph0.mpr ⟨n, rfl⟩)
      _ ≤ max ℵ₀ #M := le_max_right _ _

/-- **Slot bound.**  The slots `Σ n, Σ t : Fin n ↪ M, F n t` with countably many data per tuple
number at most `max ℵ₀ #M`. -/
theorem mk_sigma_slot_le (M : Type u) (F : ∀ n : ℕ, (Fin n ↪ M) → Type w)
    (hF : ∀ n t, #(F n t) ≤ ℵ₀) :
    #(Σ n : ℕ, Σ t : Fin n ↪ M, F n t) ≤ lift.{w} (max ℵ₀ #M) := by
  have hinner : ∀ n : ℕ, #(Σ t : Fin n ↪ M, F n t) ≤ lift.{w} (max ℵ₀ #M) := by
    intro n
    calc #(Σ t : Fin n ↪ M, F n t) = sum fun t => #(F n t) := mk_sigma _
      _ ≤ lift.{w} #(Fin n ↪ M) * ⨆ t, lift.{u} #(F n t) := sum_le_lift_mk_mul_iSup_lift _
      _ ≤ lift.{w} (max ℵ₀ #M) * ℵ₀ :=
          mul_le_mul' (lift_le.mpr (mk_embedding_fin_le M n))
            (ciSup_le' fun t => lift_le_aleph0.mpr (hF n t))
      _ = lift.{w} (max ℵ₀ #M) := by
          rw [mul_eq_left (by simp) (by simp) aleph0_ne_zero]
  calc #(Σ n : ℕ, Σ t : Fin n ↪ M, F n t) = sum fun n => #(Σ t : Fin n ↪ M, F n t) := mk_sigma _
    _ ≤ lift.{max u w} #ℕ * ⨆ n, #(Σ t : Fin n ↪ M, F n t) := sum_le_lift_mk_mul_iSup _
    _ ≤ ℵ₀ * lift.{w} (max ℵ₀ #M) := by
        rw [mk_nat, lift_aleph0]
        exact mul_le_mul' le_rfl (ciSup_le' hinner)
    _ = lift.{w} (max ℵ₀ #M) := by
        rw [mul_eq_right (by simp) (by simp) aleph0_ne_zero]

/-- **Cardinal Uniformity obstruction.**  If pairwise-disjoint bands indexed by `J` are each
witnessed by a slot over a carrier `M`, then `#J ≤ max ℵ₀ #M`. -/
theorem lift_mk_le_max_aleph0_carrier_of_pairwise_disjoint_bands {J : Type v} {V : Type w'}
    (M : Type u) (F : ∀ n : ℕ, (Fin n ↪ M) → Type w) (hF : ∀ n t, #(F n t) ≤ ℵ₀)
    {band : J → Set V} (hdisj : Pairwise fun i j => Disjoint (band i) (band j))
    {value : (Σ n : ℕ, Σ t : Fin n ↪ M, F n t) → V}
    {w : J → Σ n : ℕ, Σ t : Fin n ↪ M, F n t} (hw : ∀ j, value (w j) ∈ band j) :
    lift.{max u w} #J ≤ lift.{max v w} (max ℵ₀ #M) := by
  have h1 := lift_mk_le_of_pairwise_disjoint_bands hdisj hw
  have h2 := lift_le.{v}.mpr (mk_sigma_slot_le M F hF)
  rw [lift_lift] at h2
  exact h1.trans h2

/-- The obstruction with the witnesses chosen internally: if every band is realized by *some*
slot, then `#J ≤ max ℵ₀ #M`. -/
theorem lift_mk_le_max_aleph0_carrier_of_forall_exists_slot {J : Type v} {V : Type w'}
    (M : Type u) (F : ∀ n : ℕ, (Fin n ↪ M) → Type w) (hF : ∀ n t, #(F n t) ≤ ℵ₀)
    {band : J → Set V} (hdisj : Pairwise fun i j => Disjoint (band i) (band j))
    (value : (Σ n : ℕ, Σ t : Fin n ↪ M, F n t) → V)
    (hex : ∀ j, ∃ s, value s ∈ band j) :
    lift.{max u w} #J ≤ lift.{max v w} (max ℵ₀ #M) := by
  choose w hw using hex
  exact lift_mk_le_max_aleph0_carrier_of_pairwise_disjoint_bands M F hF hdisj (value := value) hw

end VaughtConjecture

end

end _Consolidated_006
