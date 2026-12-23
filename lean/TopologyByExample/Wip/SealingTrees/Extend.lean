/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.SealingTrees.Kill
import TopologyByExample.Wip.SealingTrees.Meet
import TopologyByExample.Forcing.TreePoset.Promise

/-!
# Extending a colouring

Let `c` be a colouring of the part of `A` below `d`, let `d ⊆ e` be countable ordinals, and let
countably many sets `Z` of demands be given. Suppose that, for each finite set `G` of nodes of `A`
in `e` which are not in `d`, there is a set `W ⊆ Z` of demands with colours in a finite set which
`c` satisfies, which are not killed by `G`, and which are not killed by finitely many nodes outside
`e`. Then `c` extends to a colouring of the part of `A` below `e` which keeps all sets `Z`. We can
also ask that finitely many given colours remain free wherever they are free for `c`.

The new colours are chosen by finite approximations `(f, H)`: the finite injective function `f` is
part of the new colouring, and no further node gets a colour in the finite set `H`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SealingTree

open TransitiveModel CccPrecaliber

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {T A E F G H W Z c d e f g p r s t u v m n x y Ψ : ZFSet.{u}}

/-- A finite set of natural numbers is bounded. -/
theorem exists_nat_bound (h : {x | x ∈ F}.Finite) (hF : F ⊆ ZFSet.omega) :
    ∃ m ∈ ZFSet.omega.{u}, ∀ x ∈ F, x ∈ m := by
  have h' : {k : ℕ | zfNat.{u} k ∈ F}.Finite :=
    h.preimage (f := fun k : ℕ ↦ zfNat.{u} k) fun _ _ _ _ h ↦ zfNat_injective h
  obtain ⟨m, hm⟩ := h'.bddAbove
  refine ⟨_, zfNat_mem_omega (m + 1), fun x hx ↦ ?_⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp (hF hx)
  exact zfNat_mem_iff.mpr (Nat.lt_succ_of_le (hm hx))

/-- The union of two finite sets. -/
theorem union_mem_fins (hx : x ∈ V) (hF : F ∈ fins V x) (hG : G ∈ fins V x) :
    F ∪ G ∈ fins V x := by
  rw [mem_fin hx] at *
  refine ⟨fun z hz ↦ (ZFSet.mem_union.mp hz).elim (fun h ↦ hF.1 h) fun h ↦ hG.1 h, ?_⟩
  exact (hF.2.union hG.2).subset fun z hz ↦ ZFSet.mem_union.mp hz

/-- Adding a member to a finite set. -/
theorem insert_mem_fins (hx : x ∈ V) (hF : F ∈ fins V x) (hy : y ∈ x) :
    insert y F ∈ fins V x := by
  rw [mem_fin hx] at *
  refine ⟨fun z hz ↦ (ZFSet.mem_insert_iff.mp hz).elim (fun h ↦ h ▸ hy) fun h ↦ hF.1 h, ?_⟩
  exact (hF.2.insert y).subset fun z hz ↦ ZFSet.mem_insert_iff.mp hz

/-- The empty set is finite. -/
theorem empty_mem_fins (hx : x ∈ V) : ∅ ∈ fins V x :=
  (mem_fin hx).mpr ⟨ZFSet.empty_subset _, by simp⟩

/-- The set of first components of a finite set of pairs is finite. -/
theorem exists_dom (hA : A ∈ V) (hf : f ∈ fins V (ZFSet.prod A ZFSet.omega)) :
    ∃ G ∈ fins V A, ∀ r, r ∈ G ↔ ∃ n, ZFSet.pair r n ∈ f := by
  obtain ⟨hs, hfin⟩ := (mem_fin (prod_mem hA omega_mem)).mp hf
  refine ⟨ZFSet.sep (fun r ↦ ∃ n, ZFSet.pair r n ∈ f) A, (mem_fin hA).mpr
    ⟨ZFSet.sep_subset, ?_⟩, fun r ↦ ?_⟩
  · refine (CohenSymmetry.finite_domain hfin).subset fun r hr ↦ ?_
    exact mem_dom.mpr (ZFSet.mem_sep.mp hr).2
  · rw [ZFSet.mem_sep]
    exact and_iff_right_of_imp fun ⟨n, h⟩ ↦ (ZFSet.pair_mem_prod.mp (hs h)).1

/-- The set of second components of a finite set of pairs is finite. -/
theorem exists_ran (hA : A ∈ V) (hf : f ∈ fins V (ZFSet.prod A ZFSet.omega)) :
    ∃ B ∈ fins V ZFSet.omega, ∀ n, n ∈ B ↔ ∃ r, ZFSet.pair r n ∈ f := by
  obtain ⟨hs, hfin⟩ := (mem_fin (prod_mem hA omega_mem)).mp hf
  refine ⟨ZFSet.sep (fun n ↦ ∃ r, ZFSet.pair r n ∈ f) ZFSet.omega, (mem_fin omega_mem).mpr
    ⟨ZFSet.sep_subset, ?_⟩, fun n ↦ ?_⟩
  · refine (hfin.image fun z ↦ ZFSet.sUnion (ZFSet.sep (fun n ↦ ∃ r, z = ZFSet.pair r n)
      ZFSet.omega)).subset fun n hn ↦ ?_
    obtain ⟨hnω, r, hr⟩ := ZFSet.mem_sep.mp hn
    refine ⟨_, hr, ?_⟩
    have : ZFSet.sep (fun n' ↦ ∃ r', ZFSet.pair r n = ZFSet.pair r' n') ZFSet.omega = {n} := by
      ext k
      rw [ZFSet.mem_sep, ZFSet.mem_singleton]
      exact ⟨fun ⟨_, _, h⟩ ↦ (ZFSet.pair_inj.mp h).2.symm, by rintro rfl; exact ⟨hnω, r, rfl⟩⟩
    exact (congrArg ZFSet.sUnion this).trans ZFSet.sUnion_singleton
  · rw [ZFSet.mem_sep]
    exact and_iff_right_of_imp fun ⟨r, h⟩ ↦ (ZFSet.pair_mem_prod.mp (hs h)).2

/-- A finite approximation of the new part of the colouring. -/
private def Good (T c d e f : ZFSet.{u}) : Prop :=
  (∀ r ∈ e, ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair r n ∈ f → r ∉ d ∧ Fre T c r n) ∧
  (∀ z ∈ f, ∃ r ∈ e, ∃ n ∈ ZFSet.omega.{u}, z = ZFSet.pair r n) ∧
  ∀ r ∈ e, ∀ n ∈ ZFSet.omega.{u}, ∀ s ∈ e, ∀ m ∈ ZFSet.omega.{u}, ZFSet.pair r n ∈ f →
    ZFSet.pair s m ∈ f → (r = s ↔ n = m)

private theorem Good.of_mem (h : Good T c d e f) (hr : ZFSet.pair r n ∈ f) :
    r ∈ e ∧ n ∈ ZFSet.omega ∧ r ∉ d ∧ Fre T c r n := by
  obtain ⟨r', hr', n', hn', he⟩ := h.2.1 _ hr
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨hr', hn', h.1 _ hr' _ hn' hr⟩

private theorem Good.eq_iff (h : Good T c d e f) (hr : ZFSet.pair r n ∈ f)
    (hs : ZFSet.pair s m ∈ f) : r = s ↔ n = m :=
  h.2.2 _ (h.of_mem hr).1 _ (h.of_mem hr).2.1 _ (h.of_mem hs).1 _ (h.of_mem hs).2.1 hr hs

/-- What is needed of a set `Z` of demands in order to be kept by the extended colouring. -/
@[expose] def Extendible (V : Set ZFSet.{u}) [TransitiveModel V] (T A c d e Z : ZFSet.{u}) : Prop :=
  ∀ G ∈ fins V A, (∀ r ∈ G, r ∉ d ∧ r ∈ e) → ∃ W ∈ V, ∃ B ∈ fins V ZFSet.omega,
    (∀ b ∈ aleph1In V, ∀ u ∈ Dem V, ZFSet.pair b u ∈ W → ZFSet.pair b u ∈ Z ∧ Avoid T c u ∧
      ¬ Kills T G u ∧ ∀ v ∈ aleph1In V, ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair v n ∈ u → n ∈ B) ∧
    Lives V T A W e

/-- A free colour which is not used by a finite approximation. -/
private theorem exists_fresh (hc : Colouring V T A c d) (hA : A ∈ V)
    (hf : f ∈ fins V (ZFSet.prod A ZFSet.omega)) (hH : H ∈ fins V ZFSet.omega)
    (ht : t ∈ aleph1In V) (hm : m ∈ ZFSet.omega.{u}) : ∃ n ∈ ZFSet.omega.{u}, m ∈ n ∧ n ∉ H ∧
      Fre T c t n ∧ ∀ r, ZFSet.pair r n ∉ f := by
  obtain ⟨hHs, hHf⟩ := (mem_fin omega_mem).mp hH
  obtain ⟨R, hR, hRm⟩ := exists_ran hA hf
  obtain ⟨hRs, hRf⟩ := (mem_fin omega_mem).mp hR
  obtain ⟨k, hk, hkb⟩ := exists_nat_bound (F := insert m (H ∪ R))
    (((hHf.union hRf).insert m).subset fun x hx ↦ by
      simpa [ZFSet.mem_insert_iff, ZFSet.mem_union] using hx) fun x hx ↦ by
      rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
      · exact hm
      · exact (ZFSet.mem_union.mp hx).elim (fun h ↦ hHs h) fun h ↦ hRs h
  obtain ⟨n, hn, hkn, hfn⟩ := hc.free t ht k hk
  have hnk : ∀ x ∈ insert m (H ∪ R), x ∈ n := fun x hx ↦
    (isOrdinal_omega.mem hn).isTransitive _ hkn (hkb x hx)
  refine ⟨n, hn, hnk m (ZFSet.mem_insert _ _), fun h ↦ ?_, hfn, fun r hr ↦ ?_⟩
  · exact ZFSet.mem_irrefl n (hnk n (ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (.inl h))))
  · exact ZFSet.mem_irrefl n (hnk n (ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr
      (.inr ((hRm n).mpr ⟨r, hr⟩)))))

/-- The set `g` gives colours to the nodes of `A` in `e` which are not in `d`. -/
private structure IsPart (V : Set ZFSet.{u}) [TransitiveModel V] (T A c d e g : ZFSet.{u}) :
    Prop where
  pairs : ∀ z ∈ g, ∃ s ∈ A, ∃ n ∈ ZFSet.omega.{u}, z = ZFSet.pair s n
  spec : ∀ {r n : ZFSet.{u}}, ZFSet.pair r n ∈ g → r ∈ e ∧ n ∈ ZFSet.omega ∧ r ∉ d ∧ Fre T c r n
  eq_iff : ∀ {r s m n : ZFSet.{u}}, ZFSet.pair r n ∈ g → ZFSet.pair s m ∈ g → (r = s ↔ n = m)
  total : ∀ r ∈ A, r ∈ e → r ∉ d → ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair r n ∈ g
  free : ∀ s ∈ e, ∀ m ∈ ZFSet.omega.{u}, ∃ n ∈ ZFSet.omega.{u}, m ∈ n ∧ Fre T c s n ∧
    ∀ r, ZFSet.pair r n ∉ g

/-- The new part of the colouring. -/
private theorem exists_part (hT : IsTree V T A) (hcV : c ∈ V) (hc : Colouring V T A c d)
    (he : e ∈ aleph1In V) (hd : d ∈ aleph1In V) (hΨ : Ψ ∈ V)
    (hΨc : IsCountableIn V Ψ) (hE : E ∈ fins V ZFSet.omega)
    (hZ : ∀ Z ∈ Ψ, Extendible V T A c d e Z) :
    ∃ g ∈ V, IsPart V T A c d e g ∧ (∀ r, ∀ n ∈ E, ZFSet.pair r n ∉ g) ∧
      ∀ Z ∈ Ψ, ∃ W, Lives V T A W e ∧ ∀ b ∈ aleph1In V, ∀ u ∈ Dem V, ZFSet.pair b u ∈ W →
        ZFSet.pair b u ∈ Z ∧ Avoid T c u ∧ Avoid T g u := by
  have hD := dem_mem (V := V)
  have hω := omega_mem (M := V)
  have hAω := prod_mem hT.A_mem hω
  have hA := hT.A_mem
  have hFA := fin_mem hA
  have hdV := TransitiveModel.trans aleph1In_mem hd
  have heV := TransitiveModel.trans aleph1In_mem he
  have hfr := definable_fre hT.T_mem
  have hav := definable_avoid hT.T_mem
  have hki := definable_kills hT.T_mem
  have hGood : Definable1 V (Good T c d e) := by
    unfold Good
    tvdef [hfr]
  let P := ZFSet.pairSep (fun f _ ↦ Good T c d e f) (fins V (ZFSet.prod A ZFSet.omega))
    (fins V ZFSet.omega)
  have hP : P ∈ V := pairSep_mem (by tvdef [hGood]) (fin_mem hAω) (fin_mem hω)
  have hPm {f H : ZFSet.{u}} : ZFSet.pair f H ∈ P ↔ f ∈ fins V (ZFSet.prod A ZFSet.omega) ∧
      H ∈ fins V ZFSet.omega ∧ Good T c d e f := TreePoset.pair_mem_sep
  have hPx {x : ZFSet.{u}} (hx : x ∈ P) : ∃ f H, x = ZFSet.pair f H := by
    obtain ⟨f, -, H, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hx
    exact ⟨f, H, rfl⟩
  let L (x y : ZFSet.{u}) := ∃ f ∈ V, ∃ H ∈ V, ∃ g ∈ V, ∃ K ∈ V, x = ZFSet.pair f H ∧
    y = ZFSet.pair g K ∧ g ⊆ f ∧ K ⊆ H ∧ ∀ r ∈ V, ∀ n ∈ K, ZFSet.pair r n ∈ f → ZFSet.pair r n ∈ g
  have hL : Definable2 V L := by tvdef
  have hPV {f H : ZFSet.{u}} (h : ZFSet.pair f H ∈ P) : f ∈ V ∧ H ∈ V := parts_mem hP h
  have hLm {f H g K : ZFSet.{u}} (h : ZFSet.pair f H ∈ P) (h' : ZFSet.pair g K ∈ P) :
      L (ZFSet.pair f H) (ZFSet.pair g K) ↔ g ⊆ f ∧ K ⊆ H ∧ ∀ r, ∀ n ∈ K, ZFSet.pair r n ∈ f →
        ZFSet.pair r n ∈ g := by
    constructor
    · rintro ⟨f', hf', H', -, g', -, K', -, h1, h2, h3, h4, h5⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
      exact ⟨h3, h4, fun r n hn hr ↦ h5 r (fst_mem hf' hr) n hn hr⟩
    · rintro ⟨h3, h4, h5⟩
      exact ⟨f, (hPV h).1, H, (hPV h).2, g, (hPV h').1, K, (hPV h').2, rfl, rfl, h3, h4,
        fun r _ n hn hr ↦ h5 r n hn hr⟩
  -- the properties to be decided
  let S₀ (Z x : ZFSet.{u}) := ∃ f ∈ V, ∃ H ∈ V, x = ZFSet.pair f H ∧ ∃ W ∈ V,
    (∀ b ∈ aleph1In V, ∀ u ∈ Dem V, ZFSet.pair b u ∈ W → ZFSet.pair b u ∈ Z ∧ Avoid T c u ∧
      Avoid T f u ∧ ∀ v ∈ aleph1In V, ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair v n ∈ u → n ∈ H) ∧
    Lives V T A W e
  let S₁ (r x : ZFSet.{u}) := ∃ f ∈ V, ∃ H ∈ V, x = ZFSet.pair f H ∧
    ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair r n ∈ f
  let S₂ (i x : ZFSet.{u}) := ∃ f ∈ V, ∃ H ∈ V, x = ZFSet.pair f H ∧
    ∃ t ∈ V, ∃ m ∈ V, i = ZFSet.pair t m ∧ ∃ n ∈ H, m ∈ n ∧ Fre T c t n ∧
      ∀ r ∈ V, ¬ ZFSet.pair r n ∈ f
  have hS₀ : Definable2 V S₀ := by
    unfold S₀ Lives Often
    tvdef [hav, hki]
  have hS₁ : Definable2 V S₁ := by tvdef
  have hS₂ : Definable2 V S₂ := by tvdef [hfr]
  let S : ℕ → ZFSet.{u} → ZFSet.{u} → Prop
    | 0 => S₀
    | 1 => S₁
    | _ => S₂
  have hS : ∀ j, Definable2 V (S j)
    | 0 => hS₀
    | 1 => hS₁
    | _ + 2 => hS₂
  have heω := prod_mem heV hω
  have hstart : ZFSet.pair ∅ E ∈ P := hPm.mpr ⟨empty_mem_fins hAω, hE, by simp [Good]⟩
  obtain ⟨C, hC, hCP, -, hpC, hCp, hCl, hCS⟩ := exists_deciding_chain (V := V)
    (I := Ψ ∪ (e ∪ ZFSet.prod e ZFSet.omega)) hP hL
    (fun x hx ↦ by
      obtain ⟨f, H, rfl⟩ := hPx hx
      exact (hLm hx hx).mpr ⟨fun _ h ↦ h, fun _ h ↦ h, fun _ _ _ h ↦ h⟩)
    (fun x hx y hy z hz hxy hyz ↦ by
      obtain ⟨f, H, rfl⟩ := hPx hx
      obtain ⟨g, K, rfl⟩ := hPx hy
      obtain ⟨g', K', rfl⟩ := hPx hz
      obtain ⟨h1, h2, h3⟩ := (hLm hx hy).mp hxy
      obtain ⟨h4, h5, h6⟩ := (hLm hy hz).mp hyz
      exact (hLm hx hz).mpr ⟨fun _ h ↦ h1 (h4 h), fun _ h ↦ h2 (h5 h),
        fun r n hn h ↦ h6 r n hn (h3 r n (h5 hn) h)⟩)
    (union_mem hΨ (union_mem heV heω))
    (isCountableIn_union hΨ (union_mem heV heω) hΨc (isCountableIn_union heV heω
      (isCountableIn_of_mem_aleph1In he) (isCountableIn_prod heV hω
        (isCountableIn_of_mem_aleph1In he) isCountableIn_omega))) 3 hS hstart
  -- the new part of the colouring
  let g := ZFSet.sep (fun z ↦ ∃ x ∈ C, ∃ f ∈ V, ∃ H ∈ V, x = ZFSet.pair f H ∧ z ∈ f)
    (ZFSet.prod A ZFSet.omega)
  have hg : g ∈ V := sep_mem_of_definable (by tvdef) hAω
  have hgm {z : ZFSet.{u}} (hz : z ∈ g) : ∃ f H, ZFSet.pair f H ∈ C ∧ z ∈ f := by
    obtain ⟨-, x, hx, f, -, H, -, rfl, h⟩ := ZFSet.mem_sep.mp hz
    exact ⟨f, H, hx, h⟩
  have hmg {f H z : ZFSet.{u}} (hx : ZFSet.pair f H ∈ C) (hz : z ∈ f) : z ∈ g :=
    ZFSet.mem_sep.mpr ⟨((mem_fin hAω).mp (hPm.mp (hCP hx)).1).1 hz, _, hx, f,
      (hPV (hCP hx)).1, H, (hPV (hCP hx)).2, rfl, hz⟩
  -- a colour in `H` is not used by nodes outside the domain of `f`
  have hcol {f H r n : ZFSet.{u}} (hx : ZFSet.pair f H ∈ C) (hn : n ∈ H)
      (hr : ZFSet.pair r n ∈ g) : ZFSet.pair r n ∈ f := by
    obtain ⟨f', H', hy, hr⟩ := hgm hr
    rcases hCl _ hx _ hy with h | h
    · exact ((hLm (hCP hx) (hCP hy)).mp h).1 hr
    · exact ((hLm (hCP hy) (hCP hx)).mp h).2.2 r n hn hr
  have hgg {r s m n : ZFSet.{u}} (hr : ZFSet.pair r n ∈ g) (hs : ZFSet.pair s m ∈ g) :
      r = s ↔ n = m := by
    obtain ⟨f, H, hx, hr⟩ := hgm hr
    obtain ⟨f', H', hy, hs⟩ := hgm hs
    rcases hCl _ hx _ hy with h | h
    · exact (hPm.mp (hCP hx)).2.2.eq_iff hr (((hLm (hCP hx) (hCP hy)).mp h).1 hs)
    · exact (hPm.mp (hCP hy)).2.2.eq_iff (((hLm (hCP hy) (hCP hx)).mp h).1 hr) hs
  have hgs {r n : ZFSet.{u}} (hr : ZFSet.pair r n ∈ g) :
      r ∈ e ∧ n ∈ ZFSet.omega ∧ r ∉ d ∧ Fre T c r n := by
    obtain ⟨f, H, hx, hr⟩ := hgm hr
    exact (hPm.mp (hCP hx)).2.2.of_mem hr
  have hfresh {f H t m : ZFSet.{u}} (hx : ZFSet.pair f H ∈ P) (ht : t ∈ aleph1In V)
      (hm : m ∈ ZFSet.omega.{u}) : ∃ n ∈ ZFSet.omega.{u}, m ∈ n ∧ n ∉ H ∧ Fre T c t n ∧
        ∀ r, ZFSet.pair r n ∉ f :=
    exists_fresh hc hT.A_mem (hPm.mp hx).1 (hPm.mp hx).2.1 ht hm
  -- each node gets a colour
  have hdom (r) (hrA : r ∈ A) (hre : r ∈ e) (hrd : r ∉ d) :
      ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair r n ∈ g := by
    obtain ⟨x, hx, h⟩ := hCS 1 (by omega) r (ZFSet.mem_union.mpr (.inr
      (ZFSet.mem_union.mpr (.inl hre))))
    have key : ∃ y ∈ P, L y x ∧ S₁ r y := by
      obtain ⟨f, H, rfl⟩ := hPx (hCP hx)
      have hxP := hCP hx
      obtain ⟨hf, hH, hfg⟩ := hPm.mp hxP
      by_cases hrf : ∃ n, ZFSet.pair r n ∈ f
      · obtain ⟨n, hn⟩ := hrf
        exact ⟨_, hxP, (hLm hxP hxP).mpr ⟨fun _ h ↦ h, fun _ h ↦ h, fun _ _ _ h ↦ h⟩, f,
          (hPV hxP).1, H, (hPV hxP).2, rfl, n, (hfg.of_mem hn).2.1, hn⟩
      obtain ⟨n, hn, -, hnH, hnf, hnu⟩ := hfresh hxP (hT.A_sub hrA) (zfNat_mem_omega 0)
      have hy : ZFSet.pair (insert (ZFSet.pair r n) f) H ∈ P := by
        refine hPm.mpr ⟨insert_mem_fins hAω hf (ZFSet.pair_mem_prod.mpr ⟨hrA, hn⟩), hH,
          fun s _ m _ h ↦ ?_, fun z hz ↦ ?_, fun s _ m _ t _ k _ h h' ↦ ?_⟩
        · rcases ZFSet.mem_insert_iff.mp h with h | h
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
            exact ⟨hrd, hnf⟩
          · exact (hfg.of_mem h).2.2
        · rcases ZFSet.mem_insert_iff.mp hz with rfl | h
          exacts [⟨r, hre, n, hn, rfl⟩, hfg.2.1 z h]
        · rcases ZFSet.mem_insert_iff.mp h with h1 | h1 <;>
            rcases ZFSet.mem_insert_iff.mp h' with h2 | h2
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
            simp
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
            exact ⟨fun e ↦ (hrf ⟨k, e ▸ h2⟩).elim, fun e ↦ (hnu t (e ▸ h2)).elim⟩
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
            exact ⟨fun e ↦ (hrf ⟨m, e ▸ h1⟩).elim, fun e ↦ (hnu s (e ▸ h1)).elim⟩
          · exact hfg.eq_iff h1 h2
      refine ⟨_, hy, (hLm hy hxP).mpr ⟨fun _ h ↦ ZFSet.mem_insert_of_mem _ h, fun _ h ↦ h,
        fun s m hm h ↦ ?_⟩, _, (hPV hy).1, H, (hPV hy).2, rfl, n, hn, ZFSet.mem_insert _ _⟩
      rcases ZFSet.mem_insert_iff.mp h with h | h
      · exact (hnH ((ZFSet.pair_inj.mp h).2 ▸ hm)).elim
      · exact h
    rcases h with ⟨f, -, H, -, rfl, n, hn, h⟩ | h
    · exact ⟨n, hn, hmg hx h⟩
    · obtain ⟨y, hy, hyx, h'⟩ := key
      exact (h y hy hyx h').elim
  -- infinitely many colours remain free
  have hres (s) (hse : s ∈ e) (m) (hm : m ∈ ZFSet.omega.{u}) :
      ∃ n ∈ ZFSet.omega.{u}, m ∈ n ∧ Fre T c s n ∧ ∀ r, ZFSet.pair r n ∉ g := by
    obtain ⟨x, hx, h⟩ := hCS 2 (by omega) (ZFSet.pair s m) (ZFSet.mem_union.mpr (.inr
      (ZFSet.mem_union.mpr (.inr (ZFSet.pair_mem_prod.mpr ⟨hse, hm⟩)))))
    have hxP := hCP hx
    have key : ∃ y ∈ P, L y x ∧ S₂ (ZFSet.pair s m) y := by
      obtain ⟨f, H, rfl⟩ := hPx hxP
      obtain ⟨hf, hH, hfg⟩ := hPm.mp hxP
      obtain ⟨n, hn, hmn, -, hnf, hnu⟩ := hfresh hxP (mem_aleph1 he hse) hm
      have hy : ZFSet.pair f (insert n H) ∈ P := hPm.mpr ⟨hf, insert_mem_fins hω hH hn, hfg⟩
      exact ⟨_, hy, (hLm hy hxP).mpr ⟨fun _ h ↦ h, fun _ h ↦ ZFSet.mem_insert_of_mem _ h,
        fun _ _ _ h ↦ h⟩, f, (hPV hy).1, _, (hPV hy).2, rfl, s, TransitiveModel.trans heV hse, m,
        TransitiveModel.trans hω hm, rfl, n, ZFSet.mem_insert _ _, hmn, hnf, fun r _ ↦ hnu r⟩
    rcases h with ⟨f, hf, H, -, rfl, t, -, k, -, h1, n, hn, hmn, hfn, hnf⟩ | h
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      exact ⟨n, ((mem_fin hω).mp (hPm.mp hxP).2.1).1 hn, hmn, hfn,
        fun r hr ↦ hnf r (fst_mem hg hr) (hcol hx hn hr)⟩
    · obtain ⟨y, hy, hyx, h'⟩ := key
      exact (h y hy hyx h').elim
  refine ⟨g, hg, ⟨fun z hz ↦ ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hz).1, hgs, hgg, hdom, hres⟩,
    fun r n hn hr ↦ ZFSet.notMem_empty _ (hcol hpC hn hr), fun Z hZΨ ↦ ?_⟩
  obtain ⟨x, hx, h⟩ := hCS 0 (by omega) Z (ZFSet.mem_union.mpr (.inl hZΨ))
  have hxP := hCP hx
  have key : ∃ y ∈ P, L y x ∧ S₀ Z y := by
    obtain ⟨f, H, rfl⟩ := hPx hxP
    obtain ⟨hf, hH, hfg⟩ := hPm.mp hxP
    obtain ⟨G, hG, hGm⟩ := exists_dom hA hf
    obtain ⟨W, hW, B, hB, hWZ, hWl⟩ := hZ Z hZΨ G hG fun r hr ↦ by
      obtain ⟨n, hn⟩ := (hGm r).mp hr
      exact ⟨(hfg.of_mem hn).2.2.1, (hfg.of_mem hn).1⟩
    have hy : ZFSet.pair f (H ∪ B) ∈ P := hPm.mpr ⟨hf, union_mem_fins hω hH hB, hfg⟩
    refine ⟨_, hy, (hLm hy hxP).mpr ⟨fun _ h ↦ h, fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
      fun _ _ _ h ↦ h⟩, f, (hPV hy).1, _, (hPV hy).2, rfl, W, hW, fun b hb u hu hbu ↦ ?_, hWl⟩
    obtain ⟨h1, h2, h3, h4⟩ := hWZ b hb u hu hbu
    exact ⟨h1, h2, fun s v n hn hsv hs ↦ h3 ⟨s, (hGm s).mpr ⟨n, hs⟩, v, n, hn, .inr hsv⟩,
      fun v hv n hn h ↦ ZFSet.mem_union.mpr (.inr (h4 v hv n hn h))⟩
  rcases h with ⟨f, -, H, -, rfl, W, -, hWZ, hWl⟩ | h
  · refine ⟨W, hWl, fun b hb u hu hbu ↦ ?_⟩
    obtain ⟨h1, h2, h3, h4⟩ := hWZ b hb u hu hbu
    refine ⟨h1, h2, fun s v n hn hsv hs ↦ ?_⟩
    obtain ⟨hv, hnω⟩ := pair_mem_dem hu hn
    exact h3 s v n hn hsv (hcol hx (h4 v hv n hnω hn) hs)
  · obtain ⟨y, hy, hyx, h'⟩ := key
    exact (h y hy hyx h').elim

/-- **The extension lemma.** -/
theorem exists_colouring (hT : IsTree V T A) (hcV : c ∈ V) (hc : Colouring V T A c d)
    (hd : d ∈ aleph1In V) (he : e ∈ aleph1In V) (hde : d ⊆ e) (hΨ : Ψ ∈ V)
    (hΨc : IsCountableIn V Ψ) (hE : E ∈ fins V ZFSet.omega)
    (hZ : ∀ Z ∈ Ψ, Extendible V T A c d e Z) :
    ∃ c' ∈ V, Colouring V T A c' e ∧ c ⊆ c' ∧ (∀ Z ∈ Ψ, Keeps V T A c' e Z) ∧
      ∀ t, ∀ n ∈ E, Fre T c t n → Fre T c' t n := by
  obtain ⟨g, hg, hp, hEg, hWg⟩ := exists_part hT hcV hc he hd hΨ hΨc hE hZ
  have hcs {r n : ZFSet.{u}} (hr : ZFSet.pair r n ∈ c) : r ∈ d := by
    obtain ⟨r', -, n', -, he, hrd⟩ := hc.pairs _ hr
    exact (ZFSet.pair_inj.mp he).1 ▸ hrd
  have hun {z : ZFSet.{u}} : z ∈ c ∪ g ↔ z ∈ c ∨ z ∈ g := ZFSet.mem_union
  refine ⟨c ∪ g, union_mem hcV hg, ⟨fun z hz ↦ ?_, fun s hs hse ↦ ?_,
    fun s hs m hm n hn h1 h2 ↦ ?_, fun s hs n hn h r hrs hr ↦ ?_, fun t ht m hm ↦ ?_⟩,
    fun z hz ↦ hun.mpr (.inl hz), fun Z hZΨ G hG hGe ↦ ?_, fun t n hn h r hr hrc ↦ ?_⟩
  · rcases hun.mp hz with hz | hz
    · obtain ⟨s, hs, n, hn, rfl, hsd⟩ := hc.pairs z hz
      exact ⟨s, hs, n, hn, rfl, hde hsd⟩
    · obtain ⟨s, hs, n, hn, rfl⟩ := hp.pairs z hz
      exact ⟨s, hs, n, hn, rfl, (hp.spec hz).1⟩
  · by_cases hsd : s ∈ d
    · obtain ⟨n, hn, h⟩ := hc.total s hs hsd
      exact ⟨n, hn, hun.mpr (.inl h)⟩
    · obtain ⟨n, hn, h⟩ := hp.total s hs hse hsd
      exact ⟨n, hn, hun.mpr (.inr h)⟩
  · rcases hun.mp h1 with h1 | h1 <;> rcases hun.mp h2 with h2 | h2
    · exact hc.unique s hs m hm n hn h1 h2
    · exact ((hp.spec h2).2.2.1 (hcs h1)).elim
    · exact ((hp.spec h1).2.2.1 (hcs h2)).elim
    · exact (hp.eq_iff h1 h2).mp rfl
  · rcases hun.mp h with h | h
    · rcases hun.mp hr with hr | hr
      · exact hc.inj s hs n hn h r hrs hr
      · exact (hp.spec hr).2.2.1 (mem_of_mem hd (hT.lt hrs) (hcs h))
    · rcases hun.mp hr with hr | hr
      · exact (hp.spec h).2.2.2 r hrs hr
      · obtain rfl := (hp.eq_iff hr h).mpr rfl
        exact ZFSet.mem_irrefl r (hT.lt hrs)
  · by_cases hs : ∃ s ∈ e, s ∉ d ∧ LeT T s t
    · obtain ⟨s, hse, hsd, hst⟩ := hs
      obtain ⟨n, hn, hmn, hfn, hng⟩ := hp.free s hse m hm
      refine ⟨n, hn, hmn, fun r hr h ↦ ?_⟩
      exact (hun.mp h).elim ((fre_congr hT hd hc.pairs hsd hst).mp hfn r hr) (hng r)
    · obtain ⟨n, hn, hmn, hfn⟩ := hc.free t ht m hm
      refine ⟨n, hn, hmn, fun r hr h ↦ ?_⟩
      exact (hun.mp h).elim (hfn r hr) fun h ↦ hs ⟨r, (hp.spec h).1, (hp.spec h).2.2.1, .inr hr⟩
  · obtain ⟨W, hWl, hW⟩ := hWg Z hZΨ
    refine (hWl G hG hGe).mono fun b hb u hu ⟨hbu, hk⟩ ↦ ?_
    obtain ⟨h1, h2, h3⟩ := hW b hb u hu hbu
    exact ⟨h1, fun s v n hn hsv hs ↦ (hun.mp hs).elim (h2 s v n hn hsv) (h3 s v n hn hsv), hk⟩
  · exact (hun.mp hrc).elim (h r hr) (hEg r n hn)

end TopologyByExample.Forcing.SealingTree
