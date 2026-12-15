/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import Mathlib.Order.WellQuasiOrder
import Mathlib.SetTheory.Cardinal.Regular
import TopologyByExample.Theorems.DomainTheoryCore

/-!
# A rigid Noetherian P-space that is not radial

Adjoin a greatest point to the grid ω₁ × ω₂ in its product order.
The open sets are the upper sets other than the singleton at the top.
Regularity of the two cardinals gives the P-space property, while the
difference in cofinalities prevents a well-ordered family in the grid
from tending to the new point.

Every subset has only finitely many minimal elements, which ensures
compactness. Rigidity follows because an order automorphism preserves
the longer of the two axes, then each horizontal row.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Cardinal Filter

namespace TopologyByExample.OpenProblems.Solutions.OrdinalGrid

open FrontierMined

private abbrev A := (ℵ₁ : Cardinal.{0}).ord.ToType
private abbrev B := (Order.succ ℵ₁ : Cardinal.{0}).ord.ToType
private abbrev Grid := A × B
private abbrev X := WithTop Grid

private theorem sizeA : #A = ℵ₁ := mk_ord_toType _
private theorem sizeB : #B = Order.succ ℵ₁ := mk_ord_toType _

private theorem cofA : Order.cof A = ℵ₁ :=
  (Ordinal.cof_toType _).trans isRegular_aleph_one.cof_ord

private theorem cofB : Order.cof B = Order.succ ℵ₁ :=
  (Ordinal.cof_toType _).trans (isRegular_succ aleph0_lt_aleph_one.le).cof_ord

private theorem bound {I J : Type} [LinearOrder J] (f : I → J) (h : #I < Order.cof J) :
    ∃ b : J, ∀ i, f i < b := by
  by_contra! he
  have hc : IsCofinal (range f) := by
    intro b
    obtain ⟨i, hi⟩ := he b
    exact ⟨_, mem_range_self i, hi⟩
  exact h.not_ge ((Order.cof_le hc).trans mk_range_le)

noncomputable local instance botA : OrderBot A :=
  have : Nonempty A := mk_ne_zero_iff.mp (by
    rw [sizeA]
    exact (aleph0_pos.trans aleph0_lt_aleph_one).ne')
  WellFoundedLT.toOrderBot A

noncomputable local instance botB : OrderBot B := WellFoundedLT.toOrderBot B

local instance gridTopology : TopologicalSpace X where
  IsOpen U := IsUpperSet U ∧ (⊤ ∈ U → ∃ p : Grid, (p : X) ∈ U)
  isOpen_univ := ⟨isUpperSet_univ, fun _ ↦ ⟨⊥, trivial⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun h ↦ ?_⟩
    obtain ⟨a, ha⟩ := hU.2 h.1
    obtain ⟨b, hb⟩ := hV.2 h.2
    exact ⟨a ⊔ b, hU.1 (WithTop.coe_le_coe.mpr le_sup_left) ha,
      hV.1 (WithTop.coe_le_coe.mpr le_sup_right) hb⟩
  isOpen_sUnion S hS := by
    refine ⟨isUpperSet_sUnion (fun U h ↦ (hS U h).1), fun h ↦ ?_⟩
    obtain ⟨U, hU, ht⟩ := mem_sUnion.mp h
    obtain ⟨a, ha⟩ := (hS U hU).2 ht
    exact ⟨a, mem_sUnion.mpr ⟨U, hU, ha⟩⟩

private theorem tail (p : Grid) : IsOpen (Ici (p : X)) :=
  ⟨IsUpperSet.Ici _, fun _ ↦ ⟨p, self_mem_Ici⟩⟩

private instance : PSpace X where
  isOpen_of_isGδ := by
    intro S h
    obtain ⟨U, ho, rfl⟩ := h.eq_iInter_nat
    refine ⟨isUpperSet_iInter (fun n ↦ (ho n).1), fun ht ↦ ?_⟩
    choose p hp using fun n ↦ (ho n).2 (mem_iInter.mp ht n)
    obtain ⟨a, ha⟩ := bound (fun n ↦ (p n).1) (by rw [cofA, mk_nat]; exact aleph0_lt_aleph_one)
    obtain ⟨b, hb⟩ := bound (fun n ↦ (p n).2) (by
      rw [cofB, mk_nat]
      exact aleph0_lt_aleph_one.trans (Order.lt_succ _))
    exact ⟨(a, b), mem_iInter.mpr fun n ↦
      (ho n).1 (WithTop.coe_le_coe.mpr ⟨(ha n).le, (hb n).le⟩) (hp n)⟩

private theorem no_limit {S : Type} [LinearOrder S] [Nonempty S] (p : S → Grid)
    (hc : Tendsto (fun s ↦ (p s : X)) atTop (𝓝 ⊤)) : False := by
  have stages (a : A) : ∃ s : S, ∀ t ≥ s, a ≤ (p t).1 := by
    obtain ⟨s, hst⟩ := eventually_atTop.mp
      (hc.eventually ((tail (a, ⊥)).mem_nhds (mem_Ici.mpr le_top)))
    refine ⟨s, fun t hts ↦ ?_⟩
    have he : ((a, ⊥) : Grid) ≤ p t :=
      WithTop.coe_le_coe.mp (hst t hts)
    exact he.1
  choose s hs' using stages
  obtain ⟨b, hb⟩ := bound (fun a ↦ (p (s a)).2) (by rw [sizeA, cofB]; exact Order.lt_succ _)
  obtain ⟨u, hu⟩ := eventually_atTop.mp
    (hc.eventually ((tail (⊥, b)).mem_nhds (mem_Ici.mpr le_top)))
  obtain ⟨a, ha⟩ := bound (fun _ : Unit ↦ (p u).1) (by
    rw [cofA]
    exact mk_le_aleph0.trans_lt aleph0_lt_aleph_one)
  have hl : u < s a := lt_of_not_ge fun he ↦ (ha ()).not_ge (hs' a u he)
  have he : ((⊥, b) : Grid) ≤ p (s a) :=
    WithTop.coe_le_coe.mp (hu (s a) hl.le)
  exact (hb a).not_ge he.2

private theorem not_radial : ¬RadialSpace X := by
  intro h
  let T := range fun p : Grid ↦ (p : X)
  have ht : ⊤ ∈ closure T := by
    apply mem_closure_iff.mpr
    intro U ho hu
    obtain ⟨p, hp⟩ := ho.2 hu
    exact ⟨_, hp, mem_range_self p⟩
  obtain ⟨S, hne, lo, wf, hs, hc⟩ := h.out T ⊤ ht
  choose p hp using fun s : S ↦ hs s.property
  exact no_limit p (hc.congr fun s ↦ (hp s).symm)

private theorem wqo : WellQuasiOrderedLE X := by
  refine ⟨fun f ↦ ?_⟩
  by_cases h : ∃ n, f (n+1) = ⊤
  · obtain ⟨n, hn⟩ := h
    exact ⟨n, n + 1, Nat.lt_succ_self _, hn.symm ▸ le_top⟩
  push Not at h
  let g (n) := (f (n+1)).untop (h n)
  obtain ⟨m, n, hmn, he⟩ := wellQuasiOrdered_le g
  refine ⟨m+1, n+1, Nat.succ_lt_succ hmn, ?_⟩
  simpa only [g, WithTop.coe_untop] using WithTop.coe_le_coe.mpr he

private instance : NoetherianSpace X := by
  rw [noetherianSpace_iff_isCompact]
  intro S
  let M := {x : X | Minimal (· ∈ S) x}
  have := wqo
  have hm : M.Finite := WellQuasiOrderedLE.finite_of_isAntichain (by
    intro x hx y hy hne hle
    exact hne (le_antisymm hle (hy.2 hx.1 hle)))
  refine isCompact_iff_finite_subcover.mpr fun U ho hcov ↦ ?_
  obtain ⟨t, ht⟩ := hm.isCompact.elim_finite_subcover U ho (fun _ h ↦ hcov h.1)
  refine ⟨t, fun x hx ↦ ?_⟩
  obtain ⟨y, hy, hmin⟩ := exists_minimal_le_of_wellFoundedLT (· ∈ S) x hx
  obtain ⟨i, hi, hu⟩ := mem_iUnion₂.mp (ht hmin)
  exact mem_iUnion₂.mpr ⟨i, hi, (ho i).1 hy hu⟩

private instance : HereditarilyLindelofSpace X :=
  ⟨fun S _ ↦ (noetherianSpace_iff_isCompact.mp inferInstance S).isLindelof⟩

private instance : LocallyCompactSpace X where
  local_compact_nhds _ N h := ⟨N, h, subset_rfl, noetherianSpace_iff_isCompact.mp inferInstance N⟩

private instance : CoreCompactSpace X := coreCompactSpace_of_locallyCompactSpace


/- On the longer axis each point has a linearly ordered principal ideal.
An order automorphism taking any such point off the axis would embed
the entire long axis into the short axis. -/
private theorem axes (e : Grid ≃o Grid) (b : B) :
    (e (⊥, b)).1 = ⊥ ∨ (e (⊥, b)).2 = ⊥ := by
  let p := e (⊥, b)
  have chain (x y : Grid) (hx : x ≤ p) (hy : y ≤ p) : x ≤ y ∨ y ≤ x := by
    have hx' : (e.symm x).1 ≤ ⊥ := (e.symm_apply_le.mpr hx).1
    have hy' : (e.symm y).1 ≤ ⊥ := (e.symm_apply_le.mpr hy).1
    rcases le_total (e.symm x).2 (e.symm y).2 with h | h
    · exact Or.inl (e.symm.le_iff_le.mp ⟨hx'.trans bot_le, h⟩)
    · exact Or.inr (e.symm.le_iff_le.mp ⟨hy'.trans bot_le, h⟩)
  rcases chain (p.1, ⊥) (⊥, p.2) ⟨le_rfl, bot_le⟩ ⟨bot_le, le_rfl⟩ with h | h
  · exact Or.inl (le_antisymm h.1 bot_le)
  · exact Or.inr (le_antisymm h.2 bot_le)

private theorem long_axis (e : Grid ≃o Grid) (b : B) : (e (⊥, b)).1 = ⊥ := by
  by_contra hn
  have short (c : B) : (e (⊥, c)).2 = ⊥ := by
    rcases axes e (max b c) with h | h
    · exact (hn (le_antisymm (((e.monotone
        (show ((⊥, b) : Grid) ≤ (⊥, max b c) from ⟨le_rfl, le_max_left _ _⟩)).1).trans h.le)
        bot_le)).elim
    · exact le_antisymm (((e.monotone
        (show ((⊥, c) : Grid) ≤ (⊥, max b c) from ⟨le_rfl, le_max_right _ _⟩)).2).trans h.le)
        bot_le
  have hi : Function.Injective (fun c : B ↦ (e (⊥, c)).1) := by
    intro x y h
    exact (Prod.mk.inj (e.injective (Prod.ext h ((short x).trans (short y).symm)))).2
  have hle := mk_le_of_injective hi
  rw [sizeA, sizeB] at hle
  exact (Order.lt_succ _).not_ge hle

private theorem axis_le (e : Grid ≃o Grid) (b : B) : (⊥, b) ≤ e (⊥, b) := by
  have h : StrictMono (fun c : B ↦ (e (⊥, c)).2) := by
    intro c d hcd
    refine lt_of_not_ge fun hdc ↦ hcd.not_ge (e.le_iff_le.mp
      (show e (⊥, d) ≤ e (⊥, c) from ?_)).2
    exact ⟨(long_axis e d).le.trans bot_le, hdc⟩
  exact ⟨bot_le, h.le_apply⟩

private theorem snd_fixed (e : Grid ≃o Grid) (p : Grid) : (e p).2 = p.2 := by
  have le (g : Grid ≃o Grid) (x : Grid) : x.2 ≤ (g x).2 :=
    ((axis_le g x.2).trans (g.monotone (show (⊥, x.2) ≤ x from ⟨bot_le, le_rfl⟩))).2
  exact le_antisymm (by simpa using le e.symm (e p)) (le e p)

private theorem grid_fixed (e : Grid ≃o Grid) (p : Grid) : e p = p := by
  have le (g : Grid ≃o Grid) (x : Grid) : x ≤ g x := by
    have h : StrictMono (fun a : A ↦ (g (a, x.2)).1) := by
      intro a b hab
      refine lt_of_not_ge fun hba ↦ hab.not_ge (g.le_iff_le.mp
        (show g (b, x.2) ≤ g (a, x.2) from ?_)).1
      exact ⟨hba, by rw [snd_fixed, snd_fixed]⟩
    exact ⟨h.le_apply, (snd_fixed g x).ge⟩
  exact le_antisymm (by simpa using le e.symm (e p)) (le e p)

private theorem fixed (e : X ≃o X) (x : X) : e x = x := by
  induction x using WithTop.recTopCoe with
  | top => exact e.map_top
  | coe p =>
    have maps (g : X ≃o X) (q : Grid) : ∃ r : Grid, g q = r := by
      have hl := g.strictMono (WithTop.coe_lt_top q)
      rw [g.map_top] at hl
      exact ⟨_, (WithTop.coe_untop _ hl.ne).symm⟩
    choose f hf using maps e
    choose r hr using maps e.symm
    let g : Grid ≃o Grid := {
      toFun := f
      invFun := r
      left_inv := fun q ↦ WithTop.coe_injective (by
        rw [← hr, ← hf, OrderIso.symm_apply_apply])
      right_inv := fun q ↦ WithTop.coe_injective (by
        rw [← hf, ← hr, OrderIso.apply_symm_apply])
      map_rel_iff' := by
        intro a b
        change f a ≤ f b ↔ a ≤ b
        rw [← WithTop.coe_le_coe, ← hf, ← hf, e.le_iff_le, WithTop.coe_le_coe] }
    exact (hf p).trans (congrArg (fun q : Grid ↦ (q : X)) (grid_fixed g p))

private theorem order (x y : X) : x ≤ y ↔ ∀ U : Set X, IsOpen U → x ∈ U → y ∈ U := by
  refine ⟨fun h _ ho ↦ ho.1 h, fun h ↦ ?_⟩
  induction x using WithTop.recTopCoe with
  | coe a => exact h _ (tail a) self_mem_Ici
  | top =>
    induction y using WithTop.recTopCoe with
    | top => exact le_rfl
    | coe b =>
      obtain ⟨c, hc⟩ := exists_gt b.2
      have he : ((⊥, c) : Grid) ≤ b :=
        WithTop.coe_le_coe.mp (h _ (tail (⊥, c)) (mem_Ici.mpr le_top))
      exact (hc.not_ge he.2).elim

private instance : RigidSpace X where
  out e := by
    have mono (f : X ≃ₜ X) {x y} (h : x ≤ y) : f x ≤ f y :=
      (order _ _).mpr fun U ho hx ↦ (order _ _).mp h _ (ho.preimage f.continuous) hx
    let g : X ≃o X := {
      toEquiv := e.toEquiv
      map_rel_iff' := by
        intro x y
        change e x ≤ e y ↔ x ≤ y
        exact ⟨fun h ↦ by simpa using mono e.symm h, mono e⟩ }
    exact Homeomorph.ext (fixed g)

public section

/-- TBE-OP-9020. Noetherian, P-space, not radial. -/
theorem op9020 : Curated100Frontier9020 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_radial⟩

/-- TBE-OP-9248. Noetherian, rigid, not radial. -/
theorem op9248 : Curated100Frontier9248 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_radial⟩

/-- TBE-OP-9568. Locally compact, P-space, not radial. -/
theorem op9568 : Curated100Frontier9568 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_radial⟩

/-- TBE-OP-9981. P-space, rigid, not radial. -/
theorem op9981 : Curated100Frontier9981 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_radial⟩

/-- TBE-OP-10081. Core-compact, P-space, not radial. -/
theorem op10081 : Curated100Frontier10081 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_radial⟩

/-- TBE-OP-10441. Hereditarily Lindelöf, P-space, not radial. -/
theorem op10441 : Curated100Frontier10441 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_radial⟩

end

end TopologyByExample.OpenProblems.Solutions.OrdinalGrid
