/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureStart.Positive
public import TopologyByExample.Forcing.CaptureStart.Bounds
public import TopologyByExample.Forcing.CaptureFrame.Product
public import TopologyByExample.Forcing.CaptureBranch.Fixed
public import TopologyByExample.Forcing.CaptureWide.Safe
public import TopologyByExample.Forcing.CaptureWideModels.Traces

/-!
# Trace preservation lemmas for wide iterations

We prove the chain-condition and preservation building blocks for
Milestone B3:

1. `positiveOrder_prod_ccc`: from `TraceCCC V X`, the product
   `positiveOrder V X m × positiveOrder V X m` has the countable chain
   condition (by mapping pairs `(A, B)` to product Borel sets on `X^{m+m}`).
2. Case 1 tree-step preservation: for a `CaptureBranch.Tall` tree `H` whose
   product with each `positiveOrder V X m` is ccc, forcing with `H.poset`
   preserves `TraceCCC`, `Sections`, and `Localizes`.
3. `accurate_lifts_traceCCC` and `accurate_lifts_sections`: when a prefix
   order `P` is ccc in a sub-preparation `N` with `ClosedOver N M` and
   `ClosedOver N M[H]`, `CaptureWide.ClosedOver.after` lifts `TraceCCC`
   and `Sections` from `N[G]` directly to `M[H][G] = M[G, H]`.

At wide limits, `C.sys.tail ∅` is not ccc, so `limit_traceCCC` and
`limit_sections` cannot be obtained from `CaptureTransport` alone; they
use the extra-vertex orders `Θ_{i,n}` of Milestone B4 (`CaptureTheta/`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureFrame
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureBranch
open CaptureEvents CapturePatterns

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M N : CTM.{u}} {G H : Set ZFSet.{u}}
  {X m A B A₁ B₁ A₂ B₂ f g p q i δ : ZFSet.{u}} {k : ℕ}

section PositiveProduct

/-- The Cartesian product of two sets of `k`-tuples inside `tuples V X (k + k)`,
read through the two projection substitutions `f` and `g`. -/
def pairTuple (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u}) (k : ℕ)
    (f g A B : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun v ↦ apply f v ∈ A ∧ apply g v ∈ B) (tuples V X (zfNat (k + k)))

/-- `pairTuple` is internal. -/
theorem pairTuple_mem (hx : X ∈ V) (hf : f ∈ V) (hg : g ∈ V) (ha : A ∈ V) (hb : B ∈ V) :
    pairTuple V X k f g A B ∈ V :=
  sep_mem_of_definable (by zfdef [def_app, app_mem])
    (tuples_mem _ hx _ (trans omega_mem (zfNat_mem_omega (k + k))))

/-- `pairTuple` of two Borel sets is Borel on `X^{k+k}`. -/
theorem pairTuple_borel (hx : X ∈ V)
    (hf : Substitution V X (zfNat k) (zfNat (k + k)) f)
    (hg : Substitution V X (zfNat k) (zfNat (k + k)) g)
    (ha : A ∈ borel V X (zfNat k)) (hb : B ∈ borel V X (zfNat k)) :
    pairTuple V X k f g A B ∈ borel V X (zfNat (k + k)) := by
  have hk := trans (omega_mem (M := V)) (zfNat_mem_omega.{u} k)
  have hkk := trans (omega_mem (M := V)) (zfNat_mem_omega.{u} (k + k))
  have htA : Test V X (zfNat (k + k)) (fun v ↦ apply f v ∈ A) :=
    (Test.of_borel hx hk ha).pull hx hk hkk hf.mem hf.func hf.read
  have htB : Test V X (zfNat (k + k)) (fun v ↦ apply g v ∈ B) :=
    (Test.of_borel hx hk hb).pull hx hk hkk hg.mem hg.func hg.read
  exact htA.and htB hx hkk

/-- `pairTuple` of two positive sets is positive on `X^{k+k}`. -/
theorem pairTuple_positive (hx : X ∈ V)
    (hef : ∀ v ∈ tuples V X (zfNat (k + k)), ∀ i : Fin k,
      apply (apply f v) (zfNat i.val) = apply v (zfNat (Fin.castAdd k i).val))
    (heg : ∀ v ∈ tuples V X (zfNat (k + k)), ∀ i : Fin k,
      apply (apply g v) (zfNat i.val) = apply v (zfNat (Fin.natAdd k i).val))
    (hjoin : ∀ t ∈ tuples V X (zfNat k), ∀ u ∈ tuples V X (zfNat k),
      ∃ v ∈ tuples V X (zfNat (k + k)), apply f v = t ∧ apply g v = u)
    (ha : Positive V X (zfNat k) A) (hb : Positive V X (zfNat k) B) :
    Positive V X (zfNat (k + k)) (pairTuple V X k f g A B) := by
  intro D hD hDX hDc
  obtain ⟨t, ht, htd, hta, htA⟩ := ha D hD hDX hDc
  have ht_mem := trans (tuples_mem _ hx _ (trans omega_mem (zfNat_mem_omega k))) ht
  let R := ran t
  have hRm : R ∈ V := ran_mem ht_mem
  have ht_func : ZFSet.IsFunc (zfNat k) X t :=
    (mem_tuples hx (zfNat_mem_omega k)).mp ht
  have hRX : R ⊆ X := by
    intro y hy
    obtain ⟨i, hi⟩ := mem_ran.mp hy
    exact (ZFSet.pair_mem_prod.mp (ht_func.1 hi)).2
  have hRc : IsCountableIn V R :=
    countable_range (trans omega_mem (zfNat_mem_omega k))
      (isCountableIn_of_subset (trans omega_mem (zfNat_mem_omega k)) omega_mem
        (fun _ hi ↦ by
          obtain ⟨n, rfl⟩ := index_cases hi
          exact zfNat_mem_omega n.val)
        isCountableIn_omega)
      ht_mem ht_func
  have hDRm : D ∪ R ∈ V := union_mem hD hRm
  have hDRX : D ∪ R ⊆ X := fun _ hz ↦ (ZFSet.mem_union.mp hz).elim (hDX ·) (hRX ·)
  have hDRc : IsCountableIn V (D ∪ R) := isCountableIn_union hD hRm hDc hRc
  obtain ⟨u, hu, hud, hua, huB⟩ := hb (D ∪ R) hDRm hDRX hDRc
  obtain ⟨v, hv, hfv, hgv⟩ := hjoin t ht u hu
  refine ⟨v, hv, ?_, ?_, ZFSet.mem_sep.mpr ⟨hv, hfv ▸ htA, hgv ▸ huB⟩⟩
  · intro i hi j hj hij
    obtain ⟨i, rfl⟩ := index_cases hi
    obtain ⟨j, rfl⟩ := index_cases hj
    have hv_split : ∀ (r : Fin (k + k)),
        (∃ i₁ : Fin k, r = Fin.castAdd k i₁ ∧
          apply v (zfNat r.val) = apply t (zfNat i₁.val)) ∨
        (∃ i₂ : Fin k, r = Fin.natAdd k i₂ ∧
          apply v (zfNat r.val) = apply u (zfNat i₂.val)) := by
      intro r
      cases r using Fin.addCases with
      | left i₁ => exact .inl ⟨i₁, rfl, by rw [← hef v hv i₁, hfv]⟩
      | right i₂ => exact .inr ⟨i₂, rfl, by rw [← heg v hv i₂, hgv]⟩
    rcases hv_split i with ⟨i₁, rfl, hi'⟩ | ⟨i₂, rfl, hi'⟩ <;>
    rcases hv_split j with ⟨j₁, rfl, hj'⟩ | ⟨j₂, rfl, hj'⟩
    · have h := htd (zfNat i₁.val) (index_mem i₁) (zfNat j₁.val) (index_mem j₁)
        (hi'.symm.trans (hij.trans hj'))
      exact h
    · exfalso
      have hmemR : apply u (zfNat j₂.val) ∈ R := by
        rw [← hj', ← hij, hi']
        exact mem_ran.mpr ⟨zfNat i₁.val, graph ht_func (index_mem i₁)⟩
      exact hua (zfNat j₂.val) (index_mem j₂) (ZFSet.mem_union.mpr (.inr hmemR))
    · exfalso
      have hmemR : apply u (zfNat i₂.val) ∈ R := by
        rw [← hi', hij, hj']
        exact mem_ran.mpr ⟨zfNat j₁.val, graph ht_func (index_mem j₁)⟩
      exact hua (zfNat i₂.val) (index_mem i₂) (ZFSet.mem_union.mpr (.inr hmemR))
    · have h := hud (zfNat i₂.val) (index_mem i₂) (zfNat j₂.val) (index_mem j₂)
        (hi'.symm.trans (hij.trans hj'))
      exact congrArg (fun n ↦ zfNat (k + n)) (zfNat_injective h)
  · intro i hi
    obtain ⟨i, rfl⟩ := index_cases hi
    cases i using Fin.addCases with
    | left i₁ =>
      rw [← hef v hv i₁, hfv]
      exact hta (zfNat i₁.val) (index_mem i₁)
    | right i₂ =>
      rw [← heg v hv i₂, hgv]
      intro hd
      exact hua (zfNat i₂.val) (index_mem i₂) (ZFSet.mem_union.mpr (.inl hd))

/-- Positivity of the intersection of two `pairTuple` sets gives compatibility in
the product of `positiveOrder`. -/
theorem pairTuple_compat {hx : X ∈ V} {hk : zfNat.{u} k ∈ ZFSet.omega.{u}}
    {hp : Positive V X (zfNat k) (tuples V X (zfNat k))}
    (hf_sub : Substitution V X (zfNat k) (zfNat (k + k)) f)
    (hg_sub : Substitution V X (zfNat k) (zfNat (k + k)) g)
    (hef : ∀ v ∈ tuples V X (zfNat (k + k)), ∀ i : Fin k,
      apply (apply f v) (zfNat i.val) = apply v (zfNat (Fin.castAdd k i).val))
    (heg : ∀ v ∈ tuples V X (zfNat (k + k)), ∀ i : Fin k,
      apply (apply g v) (zfNat i.val) = apply v (zfNat (Fin.natAdd k i).val))
    (hA₁ : A₁ ∈ positives V X (zfNat k)) (hB₁ : B₁ ∈ positives V X (zfNat k))
    (hA₂ : A₂ ∈ positives V X (zfNat k)) (hB₂ : B₂ ∈ positives V X (zfNat k))
    (hpos : Positive V X (zfNat (k + k))
      (pairTuple V X k f g A₁ B₁ ∩ pairTuple V X k f g A₂ B₂)) :
    (prodPoset (positiveOrder hx (trans omega_mem hk) hp)
      (positiveOrder hx (trans omega_mem hk) hp)).Compat
      (ZFSet.pair A₁ B₁) (ZFSet.pair A₂ B₂) := by
  have h1 : Positive V X (zfNat k) (A₁ ∩ A₂) := by
    intro D hD hDX hDc
    obtain ⟨v, hv, hvd, hva, hmem⟩ := hpos D hD hDX hDc
    obtain ⟨hm₁, hm₂⟩ := ZFSet.mem_inter.mp hmem
    obtain ⟨-, ha₁, -⟩ := ZFSet.mem_sep.mp hm₁
    obtain ⟨-, ha₂, -⟩ := ZFSet.mem_sep.mp hm₂
    refine ⟨apply f v, apply_mem_codomain hf_sub.func hv, ?_, ?_,
      ZFSet.mem_inter.mpr ⟨ha₁, ha₂⟩⟩
    · intro i hi j hj hij
      obtain ⟨i, rfl⟩ := index_cases hi
      obtain ⟨j, rfl⟩ := index_cases hj
      rw [hef v hv i, hef v hv j] at hij
      have h := hvd _ (index_mem (Fin.castAdd k i)) _ (index_mem (Fin.castAdd k j)) hij
      have : i.val = j.val := zfNat_injective h
      rw [this]
    · intro i hi
      obtain ⟨i, rfl⟩ := index_cases hi
      rw [hef v hv i]
      exact hva _ (index_mem (Fin.castAdd k i))
  have h2 : Positive V X (zfNat k) (B₁ ∩ B₂) := by
    intro D hD hDX hDc
    obtain ⟨v, hv, hvd, hva, hmem⟩ := hpos D hD hDX hDc
    obtain ⟨hm₁, hm₂⟩ := ZFSet.mem_inter.mp hmem
    obtain ⟨-, -, hb₁⟩ := ZFSet.mem_sep.mp hm₁
    obtain ⟨-, -, hb₂⟩ := ZFSet.mem_sep.mp hm₂
    refine ⟨apply g v, apply_mem_codomain hg_sub.func hv, ?_, ?_,
      ZFSet.mem_inter.mpr ⟨hb₁, hb₂⟩⟩
    · intro i hi j hj hij
      obtain ⟨i, rfl⟩ := index_cases hi
      obtain ⟨j, rfl⟩ := index_cases hj
      rw [heg v hv i, heg v hv j] at hij
      have h := hvd _ (index_mem (Fin.natAdd k i)) _ (index_mem (Fin.natAdd k j)) hij
      have heq : k + i.val = k + j.val := zfNat_injective h
      have : i.val = j.val := Nat.add_left_cancel heq
      rw [this]
    · intro i hi
      obtain ⟨i, rfl⟩ := index_cases hi
      rw [heg v hv i]
      exact hva _ (index_mem (Fin.natAdd k i))
  obtain ⟨C₁, hC₁, hCA₁, hCA₂⟩ := (positiveOrder_compat hA₁ hA₂).mpr h1
  obtain ⟨C₂, hC₂, hCB₁, hCB₂⟩ := (positiveOrder_compat hB₁ hB₂).mpr h2
  exact ⟨ZFSet.pair C₁ C₂, ZFSet.pair_mem_prod.mpr ⟨hC₁, hC₂⟩,
    prodPoset_le_iff.mpr ⟨hCA₁, hCB₁⟩, prodPoset_le_iff.mpr ⟨hCA₂, hCB₂⟩⟩

/-- From `TraceCCC V X`, the product `positiveOrder V X m × positiveOrder V X m`
satisfies the countable chain condition. -/
theorem positiveOrder_prod_ccc (hx : X ∈ V) (hm : m ∈ ZFSet.omega)
    (hp : Positive V X m (tuples V X m)) (hc : TraceCCC V X) :
    HasCCC V (prodPoset (positiveOrder hx (trans omega_mem hm) hp)
      (positiveOrder hx (trans omega_mem hm) hp)) := by
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
  let P := positiveOrder hx (trans omega_mem hm) hp
  obtain ⟨f, hf_sub, hef⟩ := select hx (Fin.castAdd k : Fin k → Fin (k + k))
  obtain ⟨g, hg_sub, heg⟩ := select hx (Fin.natAdd k : Fin k → Fin (k + k))
  have hjoin : ∀ t ∈ tuples V X (zfNat k), ∀ u ∈ tuples V X (zfNat k),
      ∃ v ∈ tuples V X (zfNat (k + k)), apply f v = t ∧ apply g v = u := by
    intro t ht u hu
    have hk := zfNat_mem_omega.{u} k
    have hkk := zfNat_mem_omega.{u} (k + k)
    obtain ⟨a, ha, rfl⟩ := tuple_cases ((mem_tuples hx hk).mp ht)
    obtain ⟨b, hb, rfl⟩ := tuple_cases ((mem_tuples hx hk).mp hu)
    have hv : zfFinSeq (k + k) (Fin.append a b) ∈ tuples V X (zfNat (k + k)) := by
      refine (mem_tuples hx hkk).mpr (tuple_func fun i ↦ ?_)
      cases i using Fin.addCases with
      | left i => rw [Fin.append_left]; exact ha i
      | right i => rw [Fin.append_right]; exact hb i
    refine ⟨_, hv,
      func_ext ((mem_tuples hx hk).mp (apply_mem_codomain hf_sub.func hv)) (tuple_func ha) ?_,
      func_ext ((mem_tuples hx hk).mp (apply_mem_codomain hg_sub.func hv)) (tuple_func hb) ?_⟩
    · intro i hi
      obtain ⟨i, rfl⟩ := index_cases hi
      rw [hef _ hv i, tuple_apply, tuple_apply, Fin.append_left]
    · intro i hi
      obtain ⟨i, rfl⟩ := index_cases hi
      rw [heg _ hv i, tuple_apply, tuple_apply, Fin.append_right]
  intro C hC hanti
  have hdef : Definable2 V fun z E ↦
      ∃ A ∈ positives V X (zfNat k), ∃ B ∈ positives V X (zfNat k),
        z = ZFSet.pair A B ∧ E = pairTuple V X k f g A B := by
    have hp_mem := positives_mem hx (trans omega_mem hm)
    have hfm := hf_sub.mem
    have hgm := hg_sub.mem
    have htm := tuples_mem _ hx _ (trans omega_mem (zfNat_mem_omega (k + k)))
    have hpt : Definable3 V fun E A B ↦ E = pairTuple V X k f g A B := by
      refine CaptureVertices.definable_op₂ (pairTuple V X k f g)
        (fun _ ha _ hb ↦ pairTuple_mem hx hfm hgm ha hb) ?_
      have hd : Definable3 V fun v A B ↦ v ∈ tuples V X (zfNat (k + k)) ∧
          apply f v ∈ A ∧ apply g v ∈ B := by zfdef [def_app, app_mem]
      exact hd.of_iff fun _ _ ↦ by
        simp only [pairTuple, ZFSet.mem_sep]
    zfdef [hpt]
  let D := ZFSet.sep (fun E ↦ ∃ z ∈ C, ∃ A ∈ positives V X (zfNat k),
    ∃ B ∈ positives V X (zfNat k), z = ZFSet.pair A B ∧ E = pairTuple V X k f g A B)
    (borel V X (zfNat (k + k)))
  have hD : D ∈ V := sep_mem_of_definable (by zfdef [hdef])
    (borel_mem _ hx _ (trans omega_mem (zfNat_mem_omega (k + k))))
  have hD_pos : ∀ E ∈ D, Positive V X (zfNat (k + k)) E := by
    intro E hE
    obtain ⟨-, z, -, A, hA, B, hB, -, rfl⟩ := ZFSet.mem_sep.mp hE
    exact pairTuple_positive hx hef heg hjoin
      (mem_positives.mp hA).2 (mem_positives.mp hB).2
  have hD_disj : ∀ E₁ ∈ D, ∀ E₂ ∈ D, E₁ ≠ E₂ →
      ¬ Positive V X (zfNat (k + k)) (E₁ ∩ E₂) := by
    intro E₁ hE₁ E₂ hE₂ hne hpos
    obtain ⟨-, z₁, hz₁, A₁, hA₁, B₁, hB₁, rfl, rfl⟩ := ZFSet.mem_sep.mp hE₁
    obtain ⟨-, z₂, hz₂, A₂, hA₂, B₂, hB₂, rfl, rfl⟩ := ZFSet.mem_sep.mp hE₂
    have hzn : ZFSet.pair A₁ B₁ ≠ ZFSet.pair A₂ B₂ := by
      rintro heq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact hne rfl
    exact hanti.2 _ hz₁ _ hz₂ hzn
      (pairTuple_compat (hk := hm) hf_sub hg_sub hef heg hA₁ hB₁ hA₂ hB₂ hpos)
  have hDc : IsCountableIn V D :=
    hc (zfNat (k + k)) (zfNat_mem_omega (k + k)) D hD ZFSet.sep_subset hD_pos hD_disj
  refine SouslinPair.countable_of_relation hC hD hDc
    (R := fun z E ↦ ∃ A ∈ positives V X (zfNat k), ∃ B ∈ positives V X (zfNat k),
      z = ZFSet.pair A B ∧ E = pairTuple V X k f g A B) (by zfdef [hdef]) ?_ ?_
  · intro z hz
    obtain ⟨A, hA, B, hB, rfl⟩ := ZFSet.mem_prod.mp (hanti.1 hz)
    refine ⟨pairTuple V X k f g A B, ZFSet.mem_sep.mpr
      ⟨pairTuple_borel hx hf_sub hg_sub (mem_positives.mp hA).1 (mem_positives.mp hB).1,
        ZFSet.pair A B, hz, A, hA, B, hB, rfl, rfl⟩, A, hA, B, hB, rfl, rfl⟩
  · intro z₁ hz₁ z₂ hz₂ E _
      ⟨A₁, hA₁, B₁, hB₁, hz₁eq, he₁⟩ ⟨A₂, hA₂, B₂, hB₂, hz₂eq, he₂⟩
    subst z₁ z₂
    by_contra hne
    have heq : pairTuple V X k f g A₁ B₁ = pairTuple V X k f g A₂ B₂ :=
      he₁.symm.trans he₂
    have hpos : Positive V X (zfNat (k + k))
        (pairTuple V X k f g A₁ B₁ ∩ pairTuple V X k f g A₂ B₂) := by
      rw [← heq]
      have hself : pairTuple V X k f g A₁ B₁ ∩ pairTuple V X k f g A₁ B₁ =
          pairTuple V X k f g A₁ B₁ :=
        ZFSet.ext fun _ ↦ ZFSet.mem_inter.trans (and_self_iff)
      rw [hself]
      exact pairTuple_positive hx hef heg hjoin
        (mem_positives.mp hA₁).2 (mem_positives.mp hB₁).2
    exact hanti.2 _ hz₁ _ hz₂ hne
      (pairTuple_compat (hk := hm) hf_sub hg_sub hef heg hA₁ hB₁ hA₂ hB₂ hpos)

end PositiveProduct

section CaseOneTree

/-- Case 1 tree-step preservation of `TraceCCC`: if `H` is a tall numbered tree whose
product with every `positiveOrder V X m` has the countable chain condition, then forcing
with `H.poset` preserves `TraceCCC` on `X`. -/
theorem tree_preserves_traceCCC {Ω π : ZFSet.{u}} (H : Tall M.carrier Ω π)
    (hx : X ∈ M.carrier)
    (hprod : ∀ m, ∀ hm : m ∈ ZFSet.omega.{u},
      ∀ hp : Positive M.carrier X m (tuples M.carrier X m),
      HasCCC M.carrier (b3ProdPoset (positiveOrder hx (trans omega_mem hm) hp) H.poset))
    (hg : IsGeneric H.poset G) : TraceCCC (M.extend _ hg).carrier X := by
  have hfix : FixedCounts M.carrier (M.extend _ hg).carrier := H.fixed hg
  intro m hm C hC hs ha hd
  have hv := trans (omega_mem (M := M.carrier)) hm
  rw [hfix.borel_eq hx hm] at hs
  have ht : C ⊆ positives M.carrier X m := fun _ hh ↦ mem_positives.mpr
    ⟨hs hh, (hfix.positive_iff hx hm).mp (ha _ hh)⟩
  rcases ZFSet.eq_empty_or_nonempty C with rfl | ⟨A, hA⟩
  · exact isCountableIn_empty
  have hpos := positive_mono (mem_positives.mp (ht hA)).2 (borel_sub hx hv (hs hA))
  refine thinIn_of_prod_hasCCC H.ccc (hprod m hm hpos) hg _ hC ht fun B hb D hd' hne he ↦ ?_
  exact hd _ hb _ hd' hne ((hfix.positive_iff hx hm).mpr
    ((positiveOrder_compat (ht hb) (ht hd')).mp he))

/-- Case 1 tree-step preservation of `Sections`. -/
theorem tree_preserves_sections {Ω π : ZFSet.{u}} (H : Tall M.carrier Ω π)
    (hx : X ∈ M.carrier) (hs : CaptureTraces.Sections M.carrier X)
    (hg : IsGeneric H.poset G) : CaptureTraces.Sections (M.extend _ hg).carrier X :=
  (H.fixed hg).sections hx hs

/-- Case 1 tree-step preservation of `Localizes`. -/
theorem tree_preserves_localizes {Ω π : ZFSet.{u}} (H : Tall M.carrier Ω π)
    (hx : X ∈ M.carrier) (hl : Localizes M.carrier M.carrier X)
    (hg : IsGeneric H.poset G) : Localizes (M.extend _ hg).carrier (M.extend _ hg).carrier X :=
  (H.fixed hg).localizes_self hx hl

end CaseOneTree

section SafeLifting

/-- Using `CaptureWide.ClosedOver.after`, `TraceCCC` lifts from a shorter-preparation
extension `N[G]` to any augmented extension `M[G, H]` over a safe cut. -/
theorem accurate_lifts_traceCCC {P : ForcingPoset N.carrier}
    (hclosed : ClosedOver N M) (hPccc : HasCCC N.carrier P)
    (hG : IsGeneric (P.lift hclosed.fixed.sub) G)
    (hx : X ∈ N.carrier)
    (hc : TraceCCC (N.extend P (generic_ground hG)).carrier X) :
    TraceCCC (M.extend _ hG).carrier X := by
  have hacc := hclosed.after hPccc hG
  exact hacc.toFixedCounts.traceCCC (subset_genericExtension _ (generic_ground hG).one_mem hx)
    hc hacc.thin

/-- Using `CaptureWide.ClosedOver.after`, `Sections` lifts from a shorter-preparation
extension `N[G]` to any augmented extension `M[G, H]` over a safe cut. -/
theorem accurate_lifts_sections {P : ForcingPoset N.carrier}
    (hclosed : ClosedOver N M) (hPccc : HasCCC N.carrier P)
    (hG : IsGeneric (P.lift hclosed.fixed.sub) G)
    (hx : X ∈ N.carrier)
    (hs : CaptureTraces.Sections (N.extend P (generic_ground hG)).carrier X) :
    CaptureTraces.Sections (M.extend _ hG).carrier X := by
  have hacc := hclosed.after hPccc hG
  exact hacc.toFixedCounts.sections (subset_genericExtension _ (generic_ground hG).one_mem hx) hs

end SafeLifting

end TopologyByExample.Forcing.CaptureWideModels
