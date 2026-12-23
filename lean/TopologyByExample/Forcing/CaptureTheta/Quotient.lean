/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.LimitTraces
public import TopologyByExample.Forcing.CaptureWideModels.Requests
public import TopologyByExample.Forcing.CaptureWide.Possible
public import TopologyByExample.Forcing.CaptureFormula.Logic

/-!
# The positive-trace quotient algebra and tree-or-Borel dichotomy

We formalize the core pure-algebra pieces of the Quotient Lemma from
`notes/forcing/eight-models/extensions.md`:

1. `restrictBelow`: the forcing `C_m ↾ B` of positive Borel subsets of a
   positive trace `B ∈ positives V X m`, ordered by inclusion, with
   `restrictBelow_ccc` from `TraceCCC V X`.
2. `fiberAt` and the Fubini equivalence (`fubini_backward` unconditionally,
   `fubini_forward` whenever the fiber-positivity predicate admits a uniform
   countable witness cover).
3. `dichotomy_tree_or_borel`: for any `CaptureBranch.Tall` tree `H`,
   either `b3ProdPoset (positiveOrder ...) H.poset` is ccc for every arity
   `m ∈ ω` (Case 1, preserving `TraceCCC`, `Sections`, and `Localizes`),
   or there exist `m ∈ ω` and a positive `B ∈ positives M.carrier X m` such
   that `positiveOrder` forces `¬ HasCCC` of `H.poset` below `B` (Case 2).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureFrame
open CaptureBranch CaptureWideModels CaptureEvents

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {G : Set ZFSet.{u}}
  {X m A B C D E f g p q r t u v : ZFSet.{u}} {k n : ℕ}

/-- The restriction of `positiveOrder` below a single positive Borel trace `B`. -/
def restrictBelow (hx : X ∈ V) (hm : m ∈ V) (hB : B ∈ positives V X m) : ForcingPoset V where
  P := ZFSet.sep (fun A ↦ A ⊆ B) (positives V X m)
  le := ZFSet.pairSep (fun A C ↦ A ⊆ C)
    (ZFSet.sep (fun A ↦ A ⊆ B) (positives V X m))
    (ZFSet.sep (fun A ↦ A ⊆ B) (positives V X m))
  one := B
  P_mem := by
    have hBm : B ∈ V := trans (positives_mem hx hm) hB
    exact sep_mem_of_definable (by zfdef) (positives_mem hx hm)
  le_mem := by
    have hBm : B ∈ V := trans (positives_mem hx hm) hB
    have hPm : ZFSet.sep (fun A ↦ A ⊆ B) (positives V X m) ∈ V :=
      sep_mem_of_definable (by zfdef) (positives_mem hx hm)
    exact pairSep_mem (by zfdef) hPm hPm
  one_mem := trans (positives_mem hx hm) hB
  one_mem_P := ZFSet.mem_sep.mpr ⟨hB, fun _ h ↦ h⟩
  le_subset := Filling.pairSep_subset
  le_refl := fun _ hA ↦ Filling.pair_mem_pairSep.mpr ⟨hA, hA, fun _ h ↦ h⟩
  le_trans := fun _ _ _ h₁ h₂ ↦ by
    obtain ⟨hA, -, h₁⟩ := Filling.pair_mem_pairSep.mp h₁
    obtain ⟨-, hC, h₂⟩ := Filling.pair_mem_pairSep.mp h₂
    exact Filling.pair_mem_pairSep.mpr ⟨hA, hC, fun _ h ↦ h₂ (h₁ h)⟩
  le_one := fun _ hA ↦ Filling.pair_mem_pairSep.mpr
    ⟨hA, ZFSet.mem_sep.mpr ⟨hB, fun _ h ↦ h⟩, (ZFSet.mem_sep.mp hA).2⟩

/-- Membership in `restrictBelow`. -/
theorem mem_restrictBelow {hx : X ∈ V} {hm : m ∈ V} {hB : B ∈ positives V X m} :
    A ∈ (restrictBelow hx hm hB).P ↔ A ∈ positives V X m ∧ A ⊆ B := by
  change A ∈ ZFSet.sep (fun A ↦ A ⊆ B) (positives V X m) ↔ _
  exact ZFSet.mem_sep

/-- Ordering in `restrictBelow`. -/
theorem restrictBelow_le {hx : X ∈ V} {hm : m ∈ V} {hB : B ∈ positives V X m} :
    (restrictBelow hx hm hB).Le A C ↔
      A ∈ positives V X m ∧ A ⊆ B ∧ C ∈ positives V X m ∧ C ⊆ B ∧ A ⊆ C := by
  rw [ForcingPoset.Le, restrictBelow, Filling.pair_mem_pairSep,
    ZFSet.mem_sep, ZFSet.mem_sep]
  tauto

/-- Compatibility in `restrictBelow` is positivity of the intersection. -/
theorem restrictBelow_compat {hx : X ∈ V} {hm : m ∈ V} {hB : B ∈ positives V X m}
    (hA : A ∈ (restrictBelow hx hm hB).P) (hC : C ∈ (restrictBelow hx hm hB).P) :
    (restrictBelow hx hm hB).Compat A C ↔ Positive V X m (A ∩ C) := by
  obtain ⟨hAp, hAB⟩ := mem_restrictBelow.mp hA
  obtain ⟨hCp, hCB⟩ := mem_restrictBelow.mp hC
  constructor
  · rintro ⟨D, hD, hDA, hDC⟩
    have hDp := (mem_restrictBelow.mp hD).1
    exact positive_mono (mem_positives.mp hDp).2 fun _ hx ↦
      ZFSet.mem_inter.mpr ⟨(restrictBelow_le.mp hDA).2.2.2.2 hx,
        (restrictBelow_le.mp hDC).2.2.2.2 hx⟩
  · intro hpos
    have hD_borel := borel_inter hx hm (mem_positives.mp hAp).1 (mem_positives.mp hCp).1
    have hD_sub : A ∩ C ⊆ B := fun _ hx ↦ hAB (ZFSet.mem_inter.mp hx).1
    have hDp : A ∩ C ∈ positives V X m := mem_positives.mpr ⟨hD_borel, hpos⟩
    have hD : A ∩ C ∈ (restrictBelow hx hm hB).P := mem_restrictBelow.mpr ⟨hDp, hD_sub⟩
    exact ⟨A ∩ C, hD,
      restrictBelow_le.mpr ⟨hDp, hD_sub, hAp, hAB, fun _ hx ↦ (ZFSet.mem_inter.mp hx).1⟩,
      restrictBelow_le.mpr ⟨hDp, hD_sub, hCp, hCB, fun _ hx ↦ (ZFSet.mem_inter.mp hx).2⟩⟩

/-- From `TraceCCC V X`, every restriction `restrictBelow B` satisfies ccc. -/
theorem restrictBelow_ccc (hx : X ∈ V) (hm : m ∈ ZFSet.omega)
    (hB : B ∈ positives V X m) (hc : TraceCCC V X) :
    HasCCC V (restrictBelow hx (trans omega_mem hm) hB) := by
  intro S hS hanti
  refine hc m hm S hS (fun _ h ↦ (mem_positives.mp (mem_restrictBelow.mp (hanti.1 h)).1).1)
    (fun _ h ↦ (mem_positives.mp (mem_restrictBelow.mp (hanti.1 h)).1).2)
    fun A hA C hC hne hpos ↦ ?_
  exact hanti.2 A hA C hC hne ((restrictBelow_compat (hanti.1 hA) (hanti.1 hC)).mpr hpos)

/-- Restricting `positiveOrder` to `B` embeds cleanly into `positiveOrder`. -/
theorem restrictBelow_sub_positiveOrder {hx : X ∈ V} {hm : m ∈ V}
    {hp : Positive V X m (tuples V X m)} {hB : B ∈ positives V X m} :
    (restrictBelow hx hm hB).P ⊆ (positiveOrder hx hm hp).P :=
  fun _ h ↦ (mem_restrictBelow.mp h).1

/-- The `y`-fiber of a set `B ⊆ X^{n+k}` at a tuple `x ∈ X^n`, read through split maps
`f : X^{n+k} → X^n` and `g : X^{n+k} → X^k`. -/
def fiberAt (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u}) (k : ℕ)
    (f g B x : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun y ↦ ∃ v ∈ tuples V X (zfNat (n + k)),
      apply f v = x ∧ apply g v = y ∧ v ∈ B)
    (tuples V X (zfNat k))

/-- Range of a finite `ZFSet` tuple is countable and contained in `X`. -/
private theorem tuple_ran_countable (hx : X ∈ V) (ht : t ∈ tuples V X (zfNat n)) :
    ran t ∈ V ∧ ran t ⊆ X ∧ IsCountableIn V (ran t) := by
  have hn := zfNat_mem_omega.{u} n
  have hnv := trans (omega_mem (M := V)) hn
  have htm := trans (tuples_mem _ hx _ hnv) ht
  have hf : ZFSet.IsFunc (zfNat n) X t := (mem_tuples hx hn).mp ht
  refine ⟨ran_mem htm, fun y hy ↦ ?_,
    countable_range hnv
      (isCountableIn_of_subset hnv omega_mem
        (fun _ hi ↦ by
          obtain ⟨i, rfl⟩ := index_cases hi
          exact zfNat_mem_omega i.val)
        isCountableIn_omega)
      htm hf⟩
  obtain ⟨i, hi⟩ := mem_ran.mp hy
  exact (ZFSet.pair_mem_prod.mp (hf.1 hi)).2

/-- Backward direction of the Fubini equivalence (`extensions.md` line 153):
if the set of `x` with positive `y`-fiber is positive, then `B` is jointly positive. -/
theorem fubini_backward (hx : X ∈ V)
    (hef : ∀ v ∈ tuples V X (zfNat (n + k)), ∀ i : Fin n,
      apply (apply f v) (zfNat i.val) = apply v (zfNat (Fin.castAdd k i).val))
    (heg : ∀ v ∈ tuples V X (zfNat (n + k)), ∀ i : Fin k,
      apply (apply g v) (zfNat i.val) = apply v (zfNat (Fin.natAdd n i).val))
    (hpos : Positive V X (zfNat n)
      (ZFSet.sep (fun x ↦ Positive V X (zfNat k) (fiberAt (n := n) V X k f g B x))
        (tuples V X (zfNat n)))) :
    Positive V X (zfNat (n + k)) B := by
  intro D hD hDX hDc
  obtain ⟨x, hxm, hxd, hxa, hxsep⟩ := hpos D hD hDX hDc
  have hfib : Positive V X (zfNat k) (fiberAt (n := n) V X k f g B x) :=
    (ZFSet.mem_sep.mp hxsep).2
  obtain ⟨hRm, hRX, hRc⟩ := tuple_ran_countable hx hxm
  have hDRm : D ∪ ran x ∈ V := union_mem hD hRm
  have hDRX : D ∪ ran x ⊆ X := fun _ hz ↦ (ZFSet.mem_union.mp hz).elim (hDX ·) (hRX ·)
  have hDRc : IsCountableIn V (D ∪ ran x) := isCountableIn_union hD hRm hDc hRc
  obtain ⟨y, hym, hyd, hya, hyfib⟩ := hfib (D ∪ ran x) hDRm hDRX hDRc
  obtain ⟨-, v, hv, hfv, hgv, hvB⟩ := ZFSet.mem_sep.mp hyfib
  have hxf : ZFSet.IsFunc (zfNat n) X x := (mem_tuples hx (zfNat_mem_omega n)).mp hxm
  refine ⟨v, hv, ?_, ?_, hvB⟩
  · intro i hi j hj hij
    obtain ⟨i, rfl⟩ := index_cases hi
    obtain ⟨j, rfl⟩ := index_cases hj
    have hv_split : ∀ (r : Fin (n + k)),
        (∃ i₁ : Fin n, r = Fin.castAdd k i₁ ∧
          apply v (zfNat r.val) = apply x (zfNat i₁.val)) ∨
        (∃ i₂ : Fin k, r = Fin.natAdd n i₂ ∧
          apply v (zfNat r.val) = apply y (zfNat i₂.val)) := by
      intro r
      cases r using Fin.addCases with
      | left i₁ => exact .inl ⟨i₁, rfl, by rw [← hef v hv i₁, hfv]⟩
      | right i₂ => exact .inr ⟨i₂, rfl, by rw [← heg v hv i₂, hgv]⟩
    rcases hv_split i with ⟨i₁, rfl, hi'⟩ | ⟨i₂, rfl, hi'⟩ <;>
    rcases hv_split j with ⟨j₁, rfl, hj'⟩ | ⟨j₂, rfl, hj'⟩
    · exact hxd _ (index_mem i₁) _ (index_mem j₁) (hi'.symm.trans (hij.trans hj'))
    · exfalso
      have hmemR : apply y (zfNat j₂.val) ∈ ran x := by
        rw [← hj', ← hij, hi']
        exact mem_ran.mpr ⟨zfNat i₁.val, graph hxf (index_mem i₁)⟩
      exact hya _ (index_mem j₂) (ZFSet.mem_union.mpr (.inr hmemR))
    · exfalso
      have hmemR : apply y (zfNat i₂.val) ∈ ran x := by
        rw [← hi', hij, hj']
        exact mem_ran.mpr ⟨zfNat j₁.val, graph hxf (index_mem j₁)⟩
      exact hya _ (index_mem i₂) (ZFSet.mem_union.mpr (.inr hmemR))
    · have h := hyd _ (index_mem i₂) _ (index_mem j₂) (hi'.symm.trans (hij.trans hj'))
      exact congrArg (fun r ↦ zfNat (n + r)) (zfNat_injective h)
  · intro i hi
    obtain ⟨i, rfl⟩ := index_cases hi
    cases i using Fin.addCases with
    | left i₁ =>
      rw [← hef v hv i₁, hfv]
      exact hxa _ (index_mem i₁)
    | right i₂ =>
      rw [← heg v hv i₂, hgv]
      intro hd
      exact hya _ (index_mem i₂) (ZFSet.mem_union.mpr (.inl hd))

/-- Forward direction of the Fubini equivalence (`extensions.md` line 153):
when every collection of non-positive fibers admits a uniform countable witness
cover, joint positivity of `B` passes to the set of `x` with positive `y`-fiber. -/
theorem fubini_forward (hx : X ∈ V) (hf_mem : f ∈ V) (hg_mem : g ∈ V) (hB_mem : B ∈ V)
    (hcover : ∀ S ∈ V, S ⊆ tuples V X (zfNat n) →
      (∀ x ∈ S, ¬ Positive V X (zfNat k) (fiberAt (n := n) V X k f g B x)) →
      ∀ D ∈ V, D ⊆ X → IsCountableIn V D →
        ∃ E ∈ V, E ⊆ X ∧ IsCountableIn V E ∧ D ⊆ E ∧
          ∀ x ∈ S, Distinct (zfNat n) x → CaptureVertices.Avoids (zfNat n) x D →
            ∀ y ∈ tuples V X (zfNat k), Distinct (zfNat k) y →
              CaptureVertices.Avoids (zfNat k) y E →
              y ∉ fiberAt (n := n) V X k f g B x)
    (hef : ∀ v ∈ tuples V X (zfNat (n + k)), ∀ i : Fin n,
      apply (apply f v) (zfNat i.val) = apply v (zfNat (Fin.castAdd k i).val))
    (heg : ∀ v ∈ tuples V X (zfNat (n + k)), ∀ i : Fin k,
      apply (apply g v) (zfNat i.val) = apply v (zfNat (Fin.natAdd n i).val))
    (hf_func : ZFSet.IsFunc (tuples V X (zfNat (n + k))) (tuples V X (zfNat n)) f)
    (hg_func : ZFSet.IsFunc (tuples V X (zfNat (n + k))) (tuples V X (zfNat k)) g)
    (hpos : Positive V X (zfNat (n + k)) B) :
    Positive V X (zfNat n)
      (ZFSet.sep (fun x ↦ Positive V X (zfNat k) (fiberAt (n := n) V X k f g B x))
        (tuples V X (zfNat n))) := by
  intro D hD hDX hDc
  have htm : tuples V X (zfNat (n + k)) ∈ V :=
    tuples_mem _ hx _ (trans omega_mem (zfNat_mem_omega (n + k)))
  have hnm : tuples V X (zfNat n) ∈ V :=
    tuples_mem _ hx _ (trans omega_mem (zfNat_mem_omega n))
  have hkm : tuples V X (zfNat k) ∈ V :=
    tuples_mem _ hx _ (trans omega_mem (zfNat_mem_omega k))
  have hkn_mem : zfNat.{u} k ∈ V := trans omega_mem (zfNat_mem_omega k)
  let S := ZFSet.sep (fun x ↦ ¬ Positive V X (zfNat k) (fiberAt (n := n) V X k f g B x))
    (tuples V X (zfNat n))
  have hS : S ∈ V := by
    have hfib_def : Definable2 V fun Y x ↦ Y = fiberAt (n := n) V X k f g B x := by
      refine CaptureTraces.definable_op₁ (fiberAt (n := n) V X k f g B)
        (fun x _ ↦ sep_mem_of_definable (by zfdef [def_app, app_mem]) hkm) ?_
      have hd : Definable2 V fun y x ↦ y ∈ tuples V X (zfNat k) ∧
          ∃ v ∈ tuples V X (zfNat (n + k)), apply f v = x ∧ apply g v = y ∧ v ∈ B := by
        zfdef [def_app, app_mem]
      exact hd.of_iff fun _ _ ↦ by
        simp only [fiberAt, ZFSet.mem_sep]
    have h1 : Definable1 V fun x ↦ ∃ Y ∈ V, Y = fiberAt (n := n) V X k f g B x ∧
        Positive V X (zfNat k) Y := by
      zfdef [hfib_def, def_positive]
    have h2 : Definable1 V fun x ↦ Positive V X (zfNat k) (fiberAt (n := n) V X k f g B x) :=
      h1.of_iff fun ρ hρ ↦ by
        constructor
        · rintro ⟨Y, _, rfl, hp⟩; exact hp
        · intro hp
          have hx0 : ρ 0 ∈ V := hρ 0
          exact ⟨_, sep_mem_of_definable (by zfdef [def_app, app_mem]) hkm, rfl, hp⟩
    exact sep_mem_of_definable (DefinablePred.not h2 |>.of_iff fun _ _ ↦ Iff.rfl) hnm
  obtain ⟨E, hE, hEX, hEc, hDE, hmiss⟩ := hcover S hS ZFSet.sep_subset
    (fun _ h ↦ (ZFSet.mem_sep.mp h).2) D hD hDX hDc
  obtain ⟨v, hv, hvd, hva, hvB⟩ := hpos E hE hEX hEc
  let x := apply f v
  let y := apply g v
  have hxm : x ∈ tuples V X (zfNat n) := apply_mem_codomain hf_func hv
  have hym : y ∈ tuples V X (zfNat k) := apply_mem_codomain hg_func hv
  have hxd : Distinct (zfNat n) x := by
    intro i hi j hj hij
    obtain ⟨i, rfl⟩ := index_cases hi
    obtain ⟨j, rfl⟩ := index_cases hj
    rw [hef v hv i, hef v hv j] at hij
    exact hvd _ (index_mem (Fin.castAdd k i)) _ (index_mem (Fin.castAdd k j)) hij
  have hxa : CaptureVertices.Avoids (zfNat n) x D := by
    intro i hi hd
    obtain ⟨i, rfl⟩ := index_cases hi
    rw [hef v hv i] at hd
    exact hva _ (index_mem (Fin.castAdd k i)) (hDE hd)
  have hyd : Distinct (zfNat k) y := by
    intro i hi j hj hij
    obtain ⟨i, rfl⟩ := index_cases hi
    obtain ⟨j, rfl⟩ := index_cases hj
    rw [heg v hv i, heg v hv j] at hij
    have h := hvd _ (index_mem (Fin.natAdd n i)) _ (index_mem (Fin.natAdd n j)) hij
    exact congrArg zfNat (Nat.add_left_cancel (zfNat_injective h))
  have hya : CaptureVertices.Avoids (zfNat k) y E := by
    intro i hi he
    obtain ⟨i, rfl⟩ := index_cases hi
    rw [heg v hv i] at he
    exact hva _ (index_mem (Fin.natAdd n i)) he
  have hyfib : y ∈ fiberAt (n := n) V X k f g B x :=
    ZFSet.mem_sep.mpr ⟨hym, v, hv, rfl, rfl, hvB⟩
  have hxpos : Positive V X (zfNat k) (fiberAt (n := n) V X k f g B x) := by
    by_contra hn
    exact hmiss x (ZFSet.mem_sep.mpr ⟨hxm, hn⟩) hxd hxa y hym hyd hya hyfib
  exact ⟨x, hxm, hxd, hxa, ZFSet.mem_sep.mpr ⟨hxm, hxpos⟩⟩

/-- Helper unfolding the ordering of `b3ProdPoset`. -/
private theorem prod_le_iff {P Q : ForcingPoset M.carrier} {p₁ q₁ p₂ q₂ : ZFSet.{u}} :
    (b3ProdPoset P Q).Le (ZFSet.pair p₁ q₁) (ZFSet.pair p₂ q₂) ↔
      p₁ ∈ P.P ∧ q₁ ∈ Q.P ∧ p₂ ∈ P.P ∧ q₂ ∈ Q.P ∧ P.Le p₁ p₂ ∧ Q.Le q₁ q₂ := by
  change ZFSet.pair (ZFSet.pair p₁ q₁) (ZFSet.pair p₂ q₂) ∈
    (b3ProdPoset P Q).le ↔ _
  rw [b3ProdPoset, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, a₁, ha₁, b₁, hb₁, a₂, ha₂, b₂, hb₂, heq, h1, h2⟩
    obtain ⟨he₁, he₂⟩ := ZFSet.pair_inj.mp heq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₂
    exact ⟨ha₁, hb₁, ha₂, hb₂, h1, h2⟩
  · rintro ⟨h1, h2, h3, h4, hl1, hl2⟩
    exact ⟨ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, ZFSet.pair_mem_prod.mpr ⟨h3, h4⟩⟩,
      p₁, h1, q₁, h2, p₂, h3, q₂, h4, rfl, hl1, hl2⟩

/-- Uniformity of `HasCCC` for a forcing poset `(P, le)` as a first-order property. -/
private theorem hasCCC_uniform : TreePoset.Uniform.{u} fun V _ ρ ↦
    ∀ A ∈ V, A ⊆ ρ 0 →
      (∀ x ∈ A, ∀ y ∈ A, x ≠ y →
        ¬ ∃ r ∈ ρ 0, ZFSet.pair r x ∈ ρ 1 ∧ ZFSet.pair r y ∈ ρ 1) →
      IsCountableIn V A := by
  unfold IsCountableIn
  uform [CaptureFormula.has_injection]

/-- If every `P`-generic preserves `HasCCC` of `Q`, then `b3ProdPoset P Q` is ccc. -/
theorem b3ProdPoset_ccc_of_all_generic {P Q : ForcingPoset M.carrier}
    (hP : HasCCC M.carrier P)
    (hall : ∀ G, ∀ hG : IsGeneric P G,
      HasCCC (M.extend P hG).carrier (Q.lift (subset_genericExtension P hG.one_mem))) :
    HasCCC M.carrier (b3ProdPoset P Q) := by
  intro A hA hanti
  let R (p q : ZFSet.{u}) := ∃ a ∈ P.P, ZFSet.pair a q ∈ A ∧ P.Le p a
  have hR_def : Definable2 M.carrier R := by
    have hPm := P.P_mem
    unfold R
    zfdef [CapturePatterns.le_def P]
  have hR_down : ∀ p q, P.Le q p → ∀ x, R p x → R q x := by
    rintro p q hqp x ⟨a, ha, hax, hpa⟩
    exact ⟨a, ha, hax, hqp.trans hpa⟩
  obtain ⟨E, hEm, hEQ, hEc, hEsub⟩ :=
    CaptureWide.possible hP Q.P_mem hR_def hR_down fun G hG ↦ by
      let W := M.extend P hG
      have hMW : M.carrier ⊆ W.carrier := subset_genericExtension P hG.one_mem
      have hGm : genericSet P G ∈ W.carrier := genericSet_mem_genericExtension P hG.toIsFilter
      let AG := ZFSet.sep (fun q ↦ ∃ a ∈ genericSet P G, ZFSet.pair a q ∈ A) Q.P
      have hAGm : AG ∈ W.carrier := by
        have hAW : A ∈ W.carrier := hMW hA
        exact sep_mem_of_definable (by zfdef) (hMW Q.P_mem)
      have hAG_anti : (Q.lift hMW).IsAntichain AG := by
        refine ⟨ZFSet.sep_subset, fun q₁ hq₁ q₂ hq₂ hne hcomp ↦ ?_⟩
        obtain ⟨hq₁Q, a₁, ha₁, ha₁A⟩ := ZFSet.mem_sep.mp hq₁
        obtain ⟨hq₂Q, a₂, ha₂, ha₂A⟩ := ZFSet.mem_sep.mp hq₂
        have ha₁G := (mem_genericSet hG.subset).mp ha₁
        have ha₂G := (mem_genericSet hG.subset).mp ha₂
        obtain ⟨a, ha, ha₁', ha₂'⟩ := hG.directed ha₁G ha₂G
        obtain ⟨r, hr, hr₁, hr₂⟩ := hcomp
        have hne' : ZFSet.pair a₁ q₁ ≠ ZFSet.pair a₂ q₂ :=
          fun h ↦ hne (ZFSet.pair_inj.mp h).2
        exact hanti.2 _ ha₁A _ ha₂A hne'
          ⟨ZFSet.pair a r, ZFSet.pair_mem_prod.mpr ⟨hG.subset ha, hr⟩,
            prod_le_iff.mpr ⟨hG.subset ha, hr, hG.subset ha₁G, hq₁Q, ha₁', hr₁⟩,
            prod_le_iff.mpr ⟨hG.subset ha, hr, hG.subset ha₂G, hq₂Q, ha₂', hr₂⟩⟩
      refine ⟨AG, hAGm, ZFSet.sep_subset, hall G hG AG hAGm hAG_anti, ?_⟩
      rintro p hp q hq ⟨a, ha, hax, hpa⟩
      exact ZFSet.mem_sep.mpr
        ⟨hq, a, (mem_genericSet hG.subset).mpr (hG.upward hp ha hpa), hax⟩
  have hfiber_ccc : ∀ q ∈ E,
      IsCountableIn M.carrier (ZFSet.sep (fun a ↦ ZFSet.pair a q ∈ A) P.P) := by
    intro q hq
    have hqM : q ∈ M.carrier := trans Q.P_mem (hEQ hq)
    let Fq := ZFSet.sep (fun a ↦ ZFSet.pair a q ∈ A) P.P
    have hFq : Fq ∈ M.carrier := sep_mem_of_definable (by zfdef) P.P_mem
    refine hP Fq hFq ⟨ZFSet.sep_subset, fun a₁ ha₁ a₂ ha₂ hne hcomp ↦ ?_⟩
    obtain ⟨ha₁P, ha₁A⟩ := ZFSet.mem_sep.mp ha₁
    obtain ⟨ha₂P, ha₂A⟩ := ZFSet.mem_sep.mp ha₂
    obtain ⟨r, hr, hr₁, hr₂⟩ := hcomp
    have hqQ := hEQ hq
    have hne' : ZFSet.pair a₁ q ≠ ZFSet.pair a₂ q := fun h ↦ hne (ZFSet.pair_inj.mp h).1
    exact hanti.2 _ ha₁A _ ha₂A hne'
      ⟨ZFSet.pair r q, ZFSet.pair_mem_prod.mpr ⟨hr, hqQ⟩,
        prod_le_iff.mpr ⟨hr, hqQ, ha₁P, hqQ, hr₁, Q.le_refl q hqQ⟩,
        prod_le_iff.mpr ⟨hr, hqQ, ha₂P, hqQ, hr₂, Q.le_refl q hqQ⟩⟩
  let S := ZFSet.sep (fun T ↦ ∃ q ∈ E,
    T = ZFSet.prod (ZFSet.sep (fun a ↦ ZFSet.pair a q ∈ A) P.P) {q}) (powersetIn M.carrier A)
  have hS_def : Definable2 M.carrier fun T q ↦
      T = ZFSet.prod (ZFSet.sep (fun a ↦ ZFSet.pair a q ∈ A) P.P) {q} := by
    have hPm := P.P_mem
    have hop : ∀ q ∈ M.carrier,
        ZFSet.prod (ZFSet.sep (fun a ↦ ZFSet.pair a q ∈ A) P.P) {q} ∈ M.carrier :=
      fun _ hq ↦ prod_mem (sep_mem_of_definable (by zfdef) hPm) (singleton_mem hq)
    refine CaptureTraces.definable_op₁ _ hop ?_
    have hd : Definable2 M.carrier fun z q ↦
        ∃ a ∈ P.P, ZFSet.pair a q ∈ A ∧ z = ZFSet.pair a q := by zfdef
    refine hd.of_iff fun ρ _ ↦ ?_
    change (∃ a ∈ P.P, ZFSet.pair a (ρ 1) ∈ A ∧ ρ 0 = ZFSet.pair a (ρ 1)) ↔
      ρ 0 ∈ ZFSet.prod (ZFSet.sep (fun a ↦ ZFSet.pair a (ρ 1) ∈ A) P.P) {ρ 1}
    constructor
    · rintro ⟨a, ha, hA', heq⟩
      rw [heq]
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨ha, hA'⟩, ZFSet.mem_singleton.mpr rfl⟩
    · intro hz
      obtain ⟨a, ha, b, hb, heq⟩ := ZFSet.mem_prod.mp hz
      obtain rfl := ZFSet.mem_singleton.mp hb
      obtain ⟨haP, haA⟩ := ZFSet.mem_sep.mp ha
      exact ⟨a, haP, haA, heq⟩
  have hSM : S ∈ M.carrier := sep_mem_of_definable (by zfdef [hS_def]) (powersetIn_mem hA)
  have hS_sub : A ⊆ ZFSet.sUnion S := by
    intro z hz
    obtain ⟨a, ha, q, hq, rfl⟩ := ZFSet.mem_prod.mp (hanti.1 hz)
    have hqE : q ∈ E := hEsub a ha q hq ⟨a, ha, hz, P.le_refl a ha⟩
    have hqM : q ∈ M.carrier := trans Q.P_mem hq
    let Tq := ZFSet.sep (fun x ↦ ZFSet.pair x q ∈ A) P.P
    have hTqM : Tq ∈ M.carrier := sep_mem_of_definable (by zfdef) P.P_mem
    refine ZFSet.mem_sUnion.mpr ⟨ZFSet.prod Tq {q}, ZFSet.mem_sep.mpr
      ⟨(mem_powersetIn hA).mpr ⟨prod_mem hTqM (singleton_mem hqM), fun w hw ↦ by
        obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hw
        obtain rfl := ZFSet.mem_singleton.mp hy
        exact (ZFSet.mem_sep.mp hx).2⟩, q, hqE, rfl⟩,
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨ha, hz⟩, ZFSet.mem_singleton.mpr rfl⟩⟩
  have hSc : IsCountableIn M.carrier S :=
    SouslinPair.countable_of_relation hSM hEm hEc
      (R := fun T q ↦ T = ZFSet.prod (ZFSet.sep (fun a ↦ ZFSet.pair a q ∈ A) P.P) {q})
      (by zfdef [hS_def]) (fun _ hT ↦ (ZFSet.mem_sep.mp hT).2)
      (fun T₁ _ T₂ _ q _ h₁ h₂ ↦ h₁.trans h₂.symm)
  have hS_cnt : ∀ T ∈ S, IsCountableIn M.carrier T := by
    intro T hT
    obtain ⟨-, q, hqE, rfl⟩ := ZFSet.mem_sep.mp hT
    have hqM : q ∈ M.carrier := trans Q.P_mem (hEQ hqE)
    exact isCountableIn_prod (sep_mem_of_definable (by zfdef) P.P_mem) (singleton_mem hqM)
      (hfiber_ccc q hqE) (isCountableIn_singleton hqM)
  exact isCountableIn_of_subset hA (sUnion_mem hSM) hS_sub
    (isCountableIn_sUnion_of_isCountableIn hSM hSc hS_cnt)

/-- If `b3ProdPoset P Q` fails ccc (where `P` is ccc), then some condition `B ∈ P.P`
forces `¬ HasCCC` of `Q` in every `P`-generic containing `B`. -/
theorem exists_cond_forcing_not_ccc {P Q : ForcingPoset M.carrier}
    (hP : HasCCC M.carrier P) (hnot : ¬ HasCCC M.carrier (b3ProdPoset P Q)) :
    ∃ B ∈ P.P, ∀ G, ∀ hG : IsGeneric P G, B ∈ G →
      ¬ HasCCC (M.extend P hG).carrier (Q.lift (subset_genericExtension P hG.one_mem)) := by
  have hex : ∃ G, ∃ hG : IsGeneric P G,
      ¬ HasCCC (M.extend P hG).carrier (Q.lift (subset_genericExtension P hG.one_mem)) := by
    by_contra! hall
    exact hnot (b3ProdPoset_ccc_of_all_generic hP hall)
  obtain ⟨G, hG, hbad⟩ := hex
  let ρ : ℕ → ZFSet.{u} := fun i ↦ if i = 0 then check P.one Q.P else check P.one Q.le
  have hv (i) : ρ i ∈ M.carrier := by
    unfold ρ; split <;> exact check_mem P.one_mem (by first | exact Q.P_mem | exact Q.le_mem)
  have hn (i) : IsName P.P (ρ i) := by
    unfold ρ; split <;> exact isName_check P.one_mem_P _
  obtain ⟨φ, hφ⟩ := hasCCC_uniform.{u}
  have hr {H} (hH : IsGeneric P H) :
      Realize (genericExtension M.carrier P.P H) φ (val H ∘ ρ) ↔
        HasCCC (M.extend P hH).carrier (Q.lift (subset_genericExtension P hH.one_mem)) := by
    refine (hφ (M.extend P hH).carrier _ fun i ↦ ⟨_, hv i, hn i, rfl⟩).trans ?_
    simp only [ρ, ite_true, Nat.one_ne_zero, ite_false, val_check hH.one_mem,
      HasCCC, ForcingPoset.IsAntichain, ForcingPoset.Incompat,
      ForcingPoset.Compat, ForcingPoset.Le, ForcingPoset.lift, and_imp]
  obtain ⟨B, hBG, hBforce⟩ := (truth_lemma hG (ZFFormula.not φ) hv hn).mp (by
    change ¬ Realize _ φ _
    exact mt (hr hG).mp hbad)
  exact ⟨B, hG.subset hBG, fun H hH hBH hccc ↦
    ((truth_lemma hH (ZFFormula.not φ) hv hn).mpr ⟨B, hBH, hBforce⟩) ((hr hH).mpr hccc)⟩

/-- Case 1 vs Case 2 dichotomy for a tall numbered tree `H` (`extensions.md` line 183):
either `b3ProdPoset (positiveOrder ...) H.poset` is ccc for every arity `m ∈ ω`
(Case 1: forcing with `H.poset` preserves `TraceCCC`, `Sections`, and `Localizes`),
or some positive trace `B ∈ positives M.carrier X m` forces `H.poset` to fail ccc
in every `positiveOrder`-generic containing `B` (Case 2). -/
theorem dichotomy_tree_or_borel {Ω π : ZFSet.{u}} (H : Tall M.carrier Ω π)
    (hx : X ∈ M.carrier) (hc : TraceCCC M.carrier X) :
    (∀ m, ∀ hm : m ∈ ZFSet.omega.{u},
      ∀ hp : Positive M.carrier X m (tuples M.carrier X m),
        HasCCC M.carrier (b3ProdPoset (positiveOrder hx (trans omega_mem hm) hp) H.poset)) ∨
    (∃ m, ∃ hm : m ∈ ZFSet.omega.{u},
      ∃ hp : Positive M.carrier X m (tuples M.carrier X m),
      ∃ B ∈ (positiveOrder hx (trans omega_mem hm) hp).P,
        ∀ G, ∀ hG : IsGeneric (positiveOrder hx (trans omega_mem hm) hp) G, B ∈ G →
          ¬ HasCCC (M.extend _ hG).carrier
            (H.poset.lift (subset_genericExtension _ hG.one_mem))) := by
  by_cases h : ∀ m, ∀ hm : m ∈ ZFSet.omega.{u},
      ∀ hp : Positive M.carrier X m (tuples M.carrier X m),
        HasCCC M.carrier (b3ProdPoset (positiveOrder hx (trans omega_mem hm) hp) H.poset)
  · exact .inl h
  · push Not at h
    obtain ⟨m, hm, hp, hnot⟩ := h
    obtain ⟨B, hB, hforce⟩ := exists_cond_forcing_not_ccc (positiveOrder_ccc hx hm hp hc) hnot
    exact .inr ⟨m, hm, hp, B, hB, hforce⟩

end TopologyByExample.Forcing.CaptureTheta
