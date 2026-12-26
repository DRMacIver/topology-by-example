/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AlphaModels.ThinSets
public import TopologyByExample.Forcing.Examples.CichonInternal
public import TopologyByExample.Forcing.HechlerIteration.Preserve
public import TopologyByExample.Forcing.AlphaModels.Catching
public import TopologyByExample.Forcing.AlphaModels.RealBook
public import TopologyByExample.Forcing.AlphaModels.SummableStems
import TopologyByExample.Forcing.FSRandom.Cichon
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionTight.Strings
import all TopologyByExample.Forcing.Examples.CichonInternal
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.RandomGuess.Uniformity

/-!
# The reals added by the iteration of the poset of strings

In a finite support iteration of length `ω₂` which uses the poset of strings cofinally often, each
family of `ℵ₁` reals belongs to a stage at which this poset is used. So no family of `ℵ₁` functions
is unbounded,
no `ℵ₁` nowhere dense trees cover the Cantor space, and there is an `ω`-hitting family without a
hitting subfamily of size `ℵ₁`. This family consists of the infinite sets of strings with at most
one string of each length. For any `ℵ₁` of them the range of a generic sequence of strings is
almost disjoint from all of them.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SummableLaver

open TransitiveModel PartitionTight Hechler RandomGuess Encodable CreatureQSet
open scoped ENNReal

/-- For any `ℵ₁` sets in the model there is an infinite set which is almost disjoint from those
which consist of codes of strings with pairwise different lengths. -/
@[expose] def EscapesIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ D ∈ M, D ⊆ powersetIn M ZFSet.omega → HasInjectionIn M D (aleph1In M) →
    ∃ A ∈ reals M, A.Infinite ∧ ∀ T : Set ℕ, natSet T ∈ D →
      (∀ s : Str, encode s ∈ T → ∀ t : Str, encode t ∈ T → s.length = t.length → s = t) →
        (A ∩ T).Finite

/-- Then some `ω`-hitting family has no hitting subfamily of size `ℵ₁`. -/
theorem EscapesIn.not_smallHittingSubfamiliesIn {M : Set ZFSet.{u}} [TransitiveModel M]
    (h : EscapesIn M) : ¬ SmallHittingSubfamiliesIn M := by
  have hA : ArithClosed (reals M) := arithClosed_reals
  refine not_smallHittingSubfamiliesIn_of_unrelated (E := fun i j ↦ ∃ s t : Str,
    i = encode s ∧ j = encode t ∧ ¬ s = t ∧ s.length = t.length) (by arith hA) (fun i ↦ ?_)
    fun D hD hDω hD1 ↦ ?_
  · by_cases hi : ∃ s : Str, i = encode s
    · obtain ⟨s, rfl⟩ := hi
      refine ((finite_length_lt (s.length + 1)).image encode).subset ?_
      rintro _ ⟨s', t, hs, rfl, -, hl⟩
      obtain rfl := encode_injective hs
      exact ⟨t, by simp [← hl], rfl⟩
    · exact Set.finite_empty.subset fun j ⟨s, _, hs, _⟩ ↦ hi ⟨s, hs⟩
  · obtain ⟨A, hA, hAi, hAD⟩ := h D hD hDω hD1
    refine ⟨A, hA, hAi, fun T hT hTu ↦ hAD T hT fun s hs t ht hl ↦ by_contra fun hne ↦ ?_⟩
    rcases lt_or_gt_of_ne fun h ↦ hne (encode_injective h) with h | h
    · exact hTu _ hs _ ht h ⟨s, t, rfl, rfl, hne, hl⟩
    · exact hTu _ ht _ hs h ⟨t, s, rfl, rfl, Ne.symm hne, hl.symm⟩

section Stems

variable {N K : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel K] {R O e H : ZFSet.{u}}

/-- The stems of the conditions in `H`. -/
private def stems (N : Set ZFSet.{u}) (H e : ZFSet.{u}) : Set (List Str) :=
  {s | ∃ ξ ∈ H, ∃ U ∈ reals N, Cond U ∧ ZFSet.pair ξ (natSet U) ∈ e ∧ IsStem U s}

private theorem stems_mem (hNK : N ⊆ K) (hH : H ∈ K) (he : e ∈ N) :
    Ar (reals K) fun s ↦ s ∈ stems N H e := by
  have h𝒦 : ArithClosed (reals K) := arithClosed_reals
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hP := hNK (powersetIn_mem hw)
  have heK := hNK he
  obtain ⟨D, hD, hDi⟩ := exists_definable (R := fun G _ (n : ℕ) ↦
    ∃ s : List Str, n = encode s ∧ Cond G ∧ IsStem G s) (PAr.ex
      (P := fun G _ (n : ℕ) (s : List Str) ↦ n = encode s ∧ Cond G ∧ IsStem G s)
        (PAr.and (by parith) (par_cond.and (par_isStem_left.{u} .snd))))
  have hD := hD K
  have hDi (n : ℕ) (G : Set ℕ) : D (zfNat n) (natSet G) (natSet G) ↔
      ∃ s : List Str, n = encode s ∧ Cond G ∧ IsStem G s := (hDi _ _ _).trans (by simp)
  have hS : {n | ∃ s ∈ stems N H e, n = encode s} ∈ reals K := by
    refine mem_reals (P := fun n ↦ ∃ ξ ∈ H, ∃ x ∈ powersetIn N ZFSet.omega.{u},
      ZFSet.pair ξ x ∈ e ∧ D n x x) (by zfdef [hD]) fun n ↦ ?_
    constructor
    · rintro ⟨ξ, hξ, x, hx, hξx, hd⟩
      obtain ⟨hx, hxw⟩ := (mem_powersetIn hw).mp hx
      obtain ⟨U, rfl⟩ := exists_natSet hxw
      obtain ⟨s, hs, hc, hUs⟩ := (hDi _ _).mp hd
      exact ⟨s, ⟨ξ, hξ, U, hx, hc, hξx, hUs⟩, hs⟩
    · rintro ⟨s, ⟨ξ, hξ, U, hU, hc, hξU, hUs⟩, hs⟩
      exact ⟨ξ, hξ, _, (mem_powersetIn hw).mpr ⟨hU, natSet_subset U⟩, hξU,
        (hDi _ _).mpr ⟨s, hs, hc, hUs⟩⟩
  have hSa : Ar (reals K) fun n : ℕ ↦ ∃ s ∈ stems N H e, n = encode s := by
    simpa [Ar] using hS
  refine (hSa.comp h𝒦 (f := fun s : List Str ↦ encode s) (by arith h𝒦)).of_iff fun s ↦ ?_
  exact ⟨fun ⟨t, ht, h⟩ ↦ encode_injective h ▸ ht, fun h ↦ ⟨s, h, rfl⟩⟩

private theorem isStems (h : IsRealCopy summablePoset N R O e) (hO : O ∈ N)
    (he : e ∈ N) (hHO : H ⊆ O)
    (hdir : ∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H, ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ η ∈ R)
    (hgen : ∀ D ∈ N, (∀ ξ ∈ O, ∃ η ∈ D, η ∈ O ∧ ZFSet.pair η ξ ∈ R) → ∃ ξ ∈ H, ξ ∈ D) :
    IsStems (reals N) (stems N H e) := by
  have h𝒩 : ArithClosed (reals N) := arithClosed_reals
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hP := powersetIn_mem hw
  have h0 : (zfNat.{u} 0) ∈ N := TransitiveModel.trans hw (zfNat_mem_omega 0)
  -- a condition with a given stem and a larger assignment
  have hext {ξ : ZFSet.{u}} (hξ : ξ ∈ O) {U : Set ℕ} (hU : U ∈ reals N) (hUc : Cond U)
      (hξU : ZFSet.pair ξ (natSet U) ∈ e) {s t : List Str} (hs : IsStem U s)
      (ht : Reach (Av U) s t) {φ : List Str → Set Str}
      (hφ : Ar (reals N) fun a : List Str × Str ↦ a.2 ∈ φ a.1) (hφs : ∀ u, weight (φ u) ≠ ∞) :
      ∃ η ∈ O, ZFSet.pair η ξ ∈ R ∧ ∃ V ∈ reals N, Cond V ∧ ZFSet.pair η (natSet V) ∈ e ∧
        IsStem V t ∧ ∀ u, φ u ⊆ Av V u := by
    let ψ (u : List Str) : Set Str := Av U u ∪ φ u
    have hψ : ∀ u, weight (ψ u) ≠ ∞ := fun u ↦ ne_top_of_le_ne_top
      (ENNReal.add_ne_top.mpr ⟨hUc.2 u, hφs u⟩) (weight_union_le _ _)
    have hV : ofPair t ψ ∈ reals N := ofPair_mem h𝒩 t
      ((Ar.or h𝒩 (ar_av h𝒩 hU) hφ).of_iff fun _ ↦ Iff.rfl)
    have hVc := cond_ofPair t hψ
    obtain ⟨η, hη, hηV⟩ := h.surj _ hV hVc
    refine ⟨η, hη, (h.le_iff η hη ξ hξ _ hV U hU hVc hUc hηV hξU).mpr
      ((le_iff_reach (isStem_ofPair t ψ) hs).mpr ⟨fun u ↦ ?_, ht⟩), _, hV, hVc, hηV,
        isStem_ofPair t ψ, fun u ↦ ?_⟩ <;> rw [av_ofPair]
    exacts [Set.subset_union_left, Set.subset_union_right]
  refine ⟨?_, fun D hD hd ↦ ?_, fun φ hφ hφs ↦ ?_⟩
  · rintro s ⟨ξ, hξ, U, hU, hUc, hξU, hs⟩ t ⟨η, hη, V, hV, hVc, hηV, ht⟩
    obtain ⟨ζ, hζ, h1, h2⟩ := hdir ξ hξ η hη
    obtain ⟨C, hC, hCc, hζC⟩ := h.total ζ (hHO hζ)
    obtain ⟨r, hr⟩ := (show Cond C from hCc).1
    exact ⟨r, ⟨ζ, hζ, C, hC, hCc, hζC, hr⟩,
      ((le_iff_reach hr hs).mp ((h.le_iff ζ (hHO hζ) ξ (hHO hξ) C hC U hU hCc hUc hζC hξU).mp
        h1)).2.1,
      ((le_iff_reach hr ht).mp ((h.le_iff ζ (hHO hζ) η (hHO hη) C hC V hV hCc hVc hζC hηV).mp
        h2)).2.1⟩
  · let T : Set ℕ := {n | ∃ s : List Str, n = encode s ∧ D s}
    have hT : T ∈ reals N := by
      have : Ar (reals N) fun n : ℕ ↦ ∃ s : List Str, n = encode s ∧ D s := by arith h𝒩 [hD]
      simpa [Ar, T] using this
    have hT' : natSet T ∈ N := hT
    obtain ⟨B, hB, hBi⟩ := exists_definable (R := fun G U (_ : ℕ) ↦
      ∃ s : List Str, encode s ∈ U ∧ Cond G ∧ IsStem G s) (PAr.ex
        (P := fun G U (_ : ℕ) (s : List Str) ↦ encode s ∈ U ∧ Cond G ∧ IsStem G s)
          (PAr.and (by parith) (par_cond.and (par_isStem_left.{u} .snd))))
    have hB := hB N
    have hBi (G : Set ℕ) : B (zfNat 0) (natSet G) (natSet T) ↔
        ∃ s : List Str, D s ∧ Cond G ∧ IsStem G s := by
      refine (hBi _ _ _).trans ?_
      have h1 (s : List Str) : encode s ∈ T ↔ D s :=
        ⟨fun ⟨t, h, ht⟩ ↦ encode_injective h ▸ ht, fun h ↦ ⟨s, rfl, h⟩⟩
      simp [h1]
    obtain ⟨ξ, hξ, hξD⟩ := hgen (ZFSet.sep (fun ξ ↦ ∃ x ∈ powersetIn N ZFSet.omega.{u},
      ZFSet.pair ξ x ∈ e ∧ B (zfNat 0) x (natSet T)) O) (sep_mem_of_definable (by zfdef [hB]) hO)
      fun ξ hξ ↦ by
        obtain ⟨U, hU, hUc, hξU⟩ := h.total ξ hξ
        have hUc : Cond U := hUc
        obtain ⟨s, hs⟩ := hUc.1
        obtain ⟨t, hr, ht⟩ := hd s (Av U) hUc.2
        obtain ⟨η, hη, hle, V, hV, hVc, hηV, hVt, -⟩ := hext hξ hU hUc hξU hs hr
          (ar_av h𝒩 hU) hUc.2
        exact ⟨η, ZFSet.mem_sep.mpr ⟨hη, _, (mem_powersetIn hw).mpr ⟨hV, natSet_subset V⟩, hηV,
          (hBi V).mpr ⟨t, ht, hVc, hVt⟩⟩, hη, hle⟩
    obtain ⟨-, x, hx, hξx, hB⟩ := ZFSet.mem_sep.mp hξD
    obtain ⟨hx, hxw⟩ := (mem_powersetIn hw).mp hx
    obtain ⟨U, rfl⟩ := exists_natSet hxw
    obtain ⟨s, hs, hc, hUs⟩ := (hBi U).mp hB
    exact ⟨s, ⟨ξ, hξ, U, hx, hc, hξx, hUs⟩, hs⟩
  · let Φ := ofPair [] φ
    have hΦ : Φ ∈ reals N := ofPair_mem h𝒩 [] hφ
    have hΦ' : natSet Φ ∈ N := hΦ
    obtain ⟨B, hB, hBi⟩ := exists_definable (R := fun G U (_ : ℕ) ↦
      Cond G ∧ ∀ x : List Str × Str, x.2 ∈ Av U x.1 → x.2 ∈ Av G x.1) (par_cond.and (PAr.all
        (P := fun G U (_ : ℕ) (x : List Str × Str) ↦ x.2 ∈ Av U x.1 → x.2 ∈ Av G x.1)
          (PAr.imp (par_av_right.{u} (by parith) (by parith))
            (par_av_left (by parith) (by parith)))))
    have hB := hB N
    have hBi (G : Set ℕ) : B (zfNat 0) (natSet G) (natSet Φ) ↔ Cond G ∧ ∀ u, φ u ⊆ Av G u := by
      refine (hBi _ _ _).trans ?_
      simp only [Φ, av_ofPair, Prod.forall]
      simp [Set.subset_def]
    obtain ⟨ξ, hξ, hξD⟩ := hgen (ZFSet.sep (fun ξ ↦ ∃ x ∈ powersetIn N ZFSet.omega.{u},
      ZFSet.pair ξ x ∈ e ∧ B (zfNat 0) x (natSet Φ)) O) (sep_mem_of_definable (by zfdef [hB]) hO)
      fun ξ hξ ↦ by
        obtain ⟨U, hU, hUc, hξU⟩ := h.total ξ hξ
        have hUc : Cond U := hUc
        obtain ⟨s, hs⟩ := hUc.1
        obtain ⟨η, hη, hle, V, hV, hVc, hηV, -, hVφ⟩ := hext hξ hU hUc hξU hs (.refl _ _) hφ hφs
        exact ⟨η, ZFSet.mem_sep.mpr ⟨hη, _, (mem_powersetIn hw).mpr ⟨hV, natSet_subset V⟩, hηV,
          (hBi V).mpr ⟨hVc, hVφ⟩⟩, hη, hle⟩
    obtain ⟨-, x, hx, hξx, hB⟩ := ZFSet.mem_sep.mp hξD
    obtain ⟨hx, hxw⟩ := (mem_powersetIn hw).mp hx
    obtain ⟨U, rfl⟩ := exists_natSet hxw
    obtain ⟨hUc, hUφ⟩ := (hBi U).mp hB
    obtain ⟨r, hr⟩ := hUc.1
    refine ⟨r, ⟨ξ, hξ, U, hx, hUc, hξx, hr⟩, ?_⟩
    rintro s ⟨η, hη, V, hV, hVc, hηV, hs⟩ hrs
    obtain ⟨ζ, hζ, h1, h2⟩ := hdir ξ hξ η hη
    obtain ⟨C, hC, hCc, hζC⟩ := h.total ζ (hHO hζ)
    obtain ⟨q, hq⟩ := (show Cond C from hCc).1
    have h3 := ((le_iff_reach hq hr).mp ((h.le_iff ζ (hHO hζ) ξ (hHO hξ) C hC U hx hCc hUc hζC
      hξx).mp h1)).2
    have h4 := ((le_iff_reach hq hs).mp ((h.le_iff ζ (hHO hζ) η (hHO hη) C hC V hV hCc hVc hζC
      hηV).mp h2)).2.1
    exact ⟨hrs, fun u k hu hk hkφ ↦ h3.2 u k hu (hk.trans h4) (hUφ u hkφ)⟩

end Stems

section Iteration

variable (M : CTM.{u}) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)

/-- The next sequence of strings after a stage of the iteration. -/
private theorem exists_generic {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier)
    (hgood : FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β))
    (hcopy : ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (FSBook.before M hb hbf hβ) K),
      ∃ e ∈ (M.extend _ hK).carrier, IsRealCopy summablePoset (M.extend _ hK).carrier
        (fsEvalRel M.carrier (apply book β) (genericSet (FSBook.before M hb hbf hβ) K))
        (aleph1In M.carrier) e) {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hb hbf (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G)
    (hK : IsGeneric (FSBook.before M hb hbf hβ) (FSCond.res M.carrier G β)) :
    ∃ g : ℕ → Str, (Ar (reals (M.extend _ hG).carrier) fun p : ℕ × Str ↦ g p.1 = p.2) ∧
      ∃ S, IsStems (reals (M.extend _ hK).carrier) S ∧ IsLimit S g := by
  obtain ⟨H, hH, hHO, -, -, hdir, hgen⟩ := b3_fsIter_stage_generic_filter M hb hbf hβ hgood hG
  obtain ⟨e, he, hc⟩ := hcopy _ hK
  have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hNK : (M.extend _ hK).carrier ⊆ (M.extend _ hG).carrier :=
    fsIter_extend_subset hb hbf (ZFSet.mem_insert _ _) (ZFSet.mem_insert_of_mem _ hβ)
      (fun _ h ↦ isOrdinal_aleph2In.isTransitive _ hβ h) hK hG rfl
  have h := isStems hc (hsub aleph1In_mem) he hHO hdir hgen
  have h𝒦 : ArithClosed (reals (M.extend _ hG).carrier) := arithClosed_reals
  obtain ⟨g, hg⟩ := h.exists_limit arithClosed_reals
  refine ⟨g, ?_, _, h, hg⟩
  have hS := stems_mem hNK hH he
  have : Ar (reals (M.extend _ hG).carrier) fun p : ℕ × Str ↦ ∃ s : List Str,
      s ∈ stems (M.extend _ hK).carrier H e ∧ s[p.1]? = some p.2 := by arith h𝒦 [hS]
  refine this.of_iff fun ⟨n, k⟩ ↦ ⟨fun ⟨s, hs, hk⟩ ↦ hg.eq s hs n k hk, fun hk ↦ ?_⟩
  obtain ⟨s, hs, hn⟩ := hg.long n
  refine ⟨s, hs, ?_⟩
  have h1 := List.getElem?_eq_getElem hn
  rw [h1, ← hk, hg.eq s hs n _ h1]

/-- A function of natural numbers of the model is a function in the model. -/
private theorem exists_omegaFun {N : Set ZFSet.{u}} [TransitiveModel N] {f : ℕ → ℕ}
    (hf : Ar (reals N) fun p : ℕ × ℕ ↦ f p.1 = p.2) :
    ∃ h ∈ omegaFunsIn N, ∀ n, apply h (zfNat n) = zfNat (f n) := by
  have h𝒩 : ArithClosed (reals N) := arithClosed_reals
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  obtain ⟨π, hπ, hpi⟩ := exists_graph_of_primrec (V := N) Primrec₂.natPair
  let S : Set ℕ := {c | ∃ p : ℕ × ℕ, c = encode p ∧ f p.1 = p.2}
  have hS : S ∈ reals N := by
    obtain ⟨Q, hQ, h⟩ : ∃ Q : ℕ × ℕ → Prop, Ar (reals N) Q ∧ ∀ p, f p.1 = p.2 ↔ Q p :=
      ⟨_, hf, fun _ ↦ Iff.rfl⟩
    have : Ar (reals N) fun c : ℕ ↦ ∃ p : ℕ × ℕ, c = encode p ∧ Q p := by arith h𝒩 [hQ]
    simp only [← h] at this
    simpa [Ar, S] using this
  have hS' : natSet S ∈ N := hS
  let h := ZFSet.pairSep (fun n m ↦ ∃ c ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair n m) c ∈ π ∧
    c ∈ natSet S) ZFSet.omega ZFSet.omega
  have hm (n m : ℕ) : ZFSet.pair (zfNat n) (zfNat m) ∈ h ↔ m = f n := by
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨n', -, m', -, he, c, hc, hp, hcS⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨c, rfl⟩ := mem_omega_iff.mp hc
      obtain rfl := (hpi _ _ _).mp hp
      obtain ⟨⟨n', m'⟩, he, h⟩ := zfNat_mem_natSet.mp hcS
      obtain ⟨h1, h2⟩ := Nat.pair_eq_pair.mp (show Nat.pair n m = Nat.pair n' m' from he)
      subst h1 h2
      exact h.symm
    · rintro rfl
      exact ⟨_, zfNat_mem_omega n, _, zfNat_mem_omega _, rfl, _, zfNat_mem_omega _,
        (hpi _ _ _).mpr rfl, zfNat_mem_natSet.mpr ⟨(n, f n), rfl, rfl⟩⟩
  have hfun : ZFSet.IsFunc ZFSet.omega ZFSet.omega h := by
    refine ⟨fun z hz ↦ ?_, fun n hn ↦ ?_⟩
    · obtain ⟨n, hn, m, hm, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hn, hm⟩
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      refine ⟨zfNat (f n), (hm n _).mpr rfl, fun m hm' ↦ ?_⟩
      obtain ⟨n', _, m', hmw, he, _⟩ := ZFSet.mem_pairSep.mp hm'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hmw
      rw [(hm n m).mp hm']
  exact ⟨h, mem_omegaFunsIn.mpr ⟨pairSep_mem (by zfdef) hw hw, hfun⟩, fun n ↦
    apply_eq_of_mem (isFunction_of_isFunc hfun) ((hm n _).mpr rfl)⟩

/-- A function in the model is given by a function of natural numbers of the model. -/
private theorem exists_fun_of_mem {N : Set ZFSet.{u}} [TransitiveModel N] {f : ZFSet.{u}}
    (hfN : f ∈ N) (hff : ZFSet.IsFunc ZFSet.omega ZFSet.omega f) : ∃ f' : ℕ → ℕ,
      (Ar (reals N) fun p : ℕ × ℕ ↦ f' p.1 = p.2) ∧ ∀ n, apply f (zfNat n) = zfNat (f' n) := by
  have h𝒩 : ArithClosed (reals N) := arithClosed_reals
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  choose f' hf' using fun n : ℕ ↦ mem_omega_iff.mp (apply_mem_codomain hff (zfNat_mem_omega n))
  have hm (n m : ℕ) : ZFSet.pair (zfNat n) (zfNat m) ∈ f ↔ f' n = m := by
    constructor
    · intro h
      exact zfNat_injective ((hf' n).symm.trans (apply_eq_of_mem (isFunction_of_isFunc hff) h))
    · rintro rfl
      exact hf' n ▸ pair_apply_mem (isFunction_of_isFunc hff)
        ((dom_eq_of_isFunc hff).symm ▸ zfNat_mem_omega n)
  obtain ⟨π, hπ, hpi⟩ := exists_graph_of_primrec (V := N) Primrec₂.natPair
  have h1 : {c | ∃ p : ℕ × ℕ, c = encode p ∧ f' p.1 = p.2} ∈ reals N := by
    refine mem_reals (P := fun c ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u},
      ZFSet.pair (ZFSet.pair n m) c ∈ π ∧ ZFSet.pair n m ∈ f) (by zfdef) fun c ↦ ?_
    constructor
    · rintro ⟨n, hn, m, hm', hp, h⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm'
      exact ⟨(n, m), (hpi _ _ _).mp hp, (hm n m).mp h⟩
    · rintro ⟨⟨n, m⟩, hc, h⟩
      exact ⟨_, zfNat_mem_omega n, _, zfNat_mem_omega m, (hpi _ _ _).mpr hc, (hm n m).mpr h⟩
  have h2 : Ar (reals N) fun c : ℕ ↦ ∃ p : ℕ × ℕ, c = encode p ∧ f' p.1 = p.2 := by
    simpa [Ar] using h1
  refine ⟨f', (h2.comp h𝒩 (f := fun p : ℕ × ℕ ↦ encode p) .encode).of_iff fun p ↦ ?_, hf'⟩
  exact ⟨fun ⟨q, h, hq⟩ ↦ encode_injective h ▸ hq, fun h ↦ ⟨p, rfl, h⟩⟩

/-- A set of binary sequences in the model is arithmetical over the model. -/
private theorem ar_toSet {N : Set ZFSet.{u}} [TransitiveModel N] {T : ZFSet.{u}} (hT : T ∈ N) :
    Ar (reals N) fun s : Str ↦ s ∈ {s : Str | toSet s ∈ T} := by
  have hB : rndBinSeqs.{u} ∈ N := rndBinSeqs_mem
  obtain ⟨C, hC, hCs⟩ := exists_coding (W := N)
  have h1 : {n | ∃ s : Str, n = encode s ∧ toSet s ∈ T} ∈ reals N := by
    refine mem_reals (P := fun n ↦ ∃ s ∈ rndBinSeqs.{u}, ZFSet.pair s n ∈ C ∧ s ∈ T)
      (by zfdef) fun n ↦ ?_
    constructor
    · rintro ⟨s, hs, hsn, hsT⟩
      obtain ⟨s, rfl⟩ := exists_toSet hs
      exact ⟨s, ((hCs s n).mp hsn).symm, hsT⟩
    · rintro ⟨s, hn, hsT⟩
      exact ⟨_, toSet_mem s, (hCs s n).mpr hn.symm, hsT⟩
  have h2 : Ar (reals N) fun n : ℕ ↦ ∃ s : Str, n = encode s ∧ toSet s ∈ T := by
    simpa [Ar] using h1
  refine (h2.comp arithClosed_reals (f := fun s : Str ↦ encode s) .encode).of_iff fun s ↦ ?_
  exact ⟨fun ⟨t, h, ht⟩ ↦ encode_injective h ▸ ht, fun h ↦ ⟨s, rfl, h⟩⟩

/-- If an iteration of length `ω₂` uses the poset of strings cofinally often, then in the final
model neither the bounding number nor the covering number of the meagre ideal is `ℵ₁`, and any `ℵ₁`
thin sets of strings can be escaped. -/
theorem not_bounding_not_meagreCovering_escapes_of_cofinal
    (hcof : ∀ α₀ ∈ aleph2In M.carrier, ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α ∧
      Avoid.AlwaysRealCopy summablePoset M hb hbf (apply book α) hα)
    {G : Set ZFSet.{u}} (hG : IsGeneric (fsIterPoset M.carrier book hb hbf (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    ¬ BoundingNumberEqAleph1In (M.extend _ hG).carrier ∧
      ¬ MeagreCoveringEqAleph1In (M.extend _ hG).carrier ∧
      EscapesIn (M.extend _ hG).carrier := by
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h𝒦 : ArithClosed (reals (M.extend _ hG).carrier) := arithClosed_reals
  have hwi {B : ZFSet.{u}} (hB : B ∈ M.carrier) (hc : IsCountableIn M.carrier B) :
      HasInjectionIn M.carrier B (aleph1In M.carrier) :=
    hasInjectionIn_trans hB hw aleph1In_mem hc (hasInjectionIn_of_subset hw omega_subset_aleph1In)
  have hres {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) :
      IsGeneric (FSBook.before M hb hbf hβ) (FSCond.res M.carrier G β) :=
    fsIter_generic_restrict hb hbf (ZFSet.mem_insert _ _) (ZFSet.mem_insert_of_mem _ hβ)
      (fun _ h ↦ isOrdinal_aleph2In.isTransitive _ hβ h) hG
  -- a later stage at which the poset of strings is used
  have hlate {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) :
      ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier),
        (M.extend _ (hres hβ)).carrier ⊆ (M.extend _ (hres hα)).carrier ∧
        Avoid.AlwaysRealCopy summablePoset M hb hbf (apply book α) hα := by
    obtain ⟨α, hα, hβα, hc⟩ := hcof β hβ
    have hs := (isOrdinal_aleph2In.mem hα).isTransitive _ hβα
    refine ⟨α, hα, fsIter_extend_subset hb hbf (ZFSet.mem_insert_of_mem _ hα)
      (ZFSet.mem_insert_of_mem _ hβ) hs (hres hβ) (hres hα) (Set.ext fun p ↦
        ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, ?_⟩, h.2⟩⟩), hc⟩
    exact fsDomain_mono (TransitiveModel.trans aleph2In_mem hβ)
      (TransitiveModel.trans aleph2In_mem hα) hs h.2
  refine ⟨?_, ?_, ?_⟩
  · rintro ⟨F, hF, hFi, hFs, hFu⟩
    have hww := prod_mem hw hw
    obtain ⟨β₀, hβ₀, hFβ⟩ := fsIter_aleph1_subset_stage M hb hbf hww (hwi hww
      (hasInjectionIn_card_prod_self hw (isCardinalIn_alephNatIn 0) fun _ h ↦ h)) hG hF
      (fun f hf ↦ (mem_powersetIn (hsub hww)).mpr ⟨(mem_omegaFunsIn.mp (hFs hf)).1,
        (mem_omegaFunsIn.mp (hFs hf)).2.1⟩) hFi
    obtain ⟨β, hβ, hββ, hcp⟩ := hlate hβ₀
    obtain ⟨g, hg, S, hS, hSg⟩ := exists_generic M hb hbf hβ
      (hcp.stageGood _ M hb hbf (apply_mem_codomain hbf hβ)).1 hcp hG
      (hres hβ)
    obtain ⟨h, hh, hhg⟩ := exists_omegaFun (f := fun n ↦ (g n).length) (by
      obtain ⟨Q, hQ, hQi⟩ : ∃ Q : ℕ × Str → Prop, Ar (reals (M.extend _ hG).carrier) Q ∧
          ∀ n k, g n = k ↔ Q (n, k) := ⟨_, hg, fun _ _ ↦ Iff.rfl⟩
      have : Ar (reals (M.extend _ hG).carrier) fun p : ℕ × ℕ ↦ ∃ k : Str, Q (p.1, k) ∧
          k.length = p.2 := by arith h𝒦 [hQ]
      simp only [← hQi] at this
      exact this.of_iff fun p ↦ by simp)
    obtain ⟨f, hf, hn⟩ := hFu h hh
    have hfβ := hββ (hFβ f hf)
    obtain ⟨f', hfa, hf'⟩ := exists_fun_of_mem hfβ (mem_omegaFunsIn.mp (hFs hf)).2
    obtain ⟨m, hm⟩ := hS.dominates arithClosed_reals hSg hfa
    refine hn ⟨zfNat m, zfNat_mem_omega m, fun n hn hmn ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    have hmn : m ≤ n := by
      by_contra hlt
      exact ZFSet.mem_irrefl _ (hmn (zfNat_mem_iff.mpr (not_le.mp hlt)))
    rw [hhg, hf']
    exact (isOrdinal_omega.mem (zfNat_mem_omega _)).isTransitive _ (zfNat_mem_iff.mpr (hm n hmn))
  · rintro ⟨F, hF, hFi, hFn, hFc⟩
    obtain ⟨β₀, hβ₀, hFβ⟩ := fsIter_aleph1_subset_stage M hb hbf rndBinSeqs_mem
      (hwi rndBinSeqs_mem isCountableIn_rndBinSeqs) hG hF
      (fun T hT ↦ (mem_powersetIn rndBinSeqs_mem).mpr ⟨TransitiveModel.trans hF hT,
        (hFn T hT).1⟩) hFi
    obtain ⟨β, hβ, hββ, hcp⟩ := hlate hβ₀
    obtain ⟨g, hg, S, hS, hSg⟩ := exists_generic M hb hbf hβ
      (hcp.stageGood _ M hb hbf (apply_mem_codomain hbf hβ)).1 hcp hG
      (hres hβ)
    obtain ⟨c, hc, hcs⟩ := exists_point (V := (M.extend _ hG).carrier)
      (x := fun i ↦ hd (g i)) (by
        obtain ⟨Q, hQ, hQi⟩ : ∃ Q : ℕ × Str → Prop, Ar (reals (M.extend _ hG).carrier) Q ∧
          ∀ n k, g n = k ↔ Q (n, k) := ⟨_, hg, fun _ _ ↦ Iff.rfl⟩
        have : Ar (reals (M.extend _ hG).carrier) fun n : ℕ ↦ ∃ k : Str, Q (n, k) ∧
            hd k = true := by arith h𝒦 [hQ, primrec_hd]
        simp only [← hQi] at this
        exact this.of_iff fun p ↦ by simp)
    obtain ⟨T, hT, hcT⟩ := hFc c hc
    have hTβ := hββ (hFβ T hT)
    obtain ⟨-, hTn⟩ := hFn T hT
    obtain ⟨n, hn⟩ := hS.exists_seg_notMem arithClosed_reals hSg (T := {s | toSet s ∈ T})
      (ar_toSet hTβ) fun s ↦ by
      obtain ⟨t, ht, hst, htT⟩ := hTn _ (toSet_mem s)
      obtain ⟨t, rfl⟩ := exists_toSet ht
      exact ⟨t, toSet_subset.mp hst, htT⟩
    exact hn (hcT _ (toSet_mem _) ((hcs _).mpr (by simp)))
  · intro D hD hDω hD1
    obtain ⟨β₀, hβ₀, hDβ⟩ := fsIter_aleph1_subset_stage M hb hbf hw (hwi hw isCountableIn_omega)
      hG hD (fun x hx ↦ hDω hx) hD1
    obtain ⟨β, hβ, hββ, hcp⟩ := hlate hβ₀
    obtain ⟨g, hg, S, hS, hSg⟩ := exists_generic M hb hbf hβ
      (hcp.stageGood _ M hb hbf (apply_mem_codomain hbf hβ)).1 hcp hG
      (hres hβ)
    refine ⟨{n | ∃ i : ℕ, n = encode (g i)}, ?_, ?_, fun T hT hTu ↦ ?_⟩
    · obtain ⟨Q, hQ, hQi⟩ : ∃ Q : ℕ × Str → Prop, Ar (reals (M.extend _ hG).carrier) Q ∧
        ∀ n k, g n = k ↔ Q (n, k) := ⟨_, hg, fun _ _ ↦ Iff.rfl⟩
      have : Ar (reals (M.extend _ hG).carrier) fun n : ℕ ↦ ∃ (i : ℕ) (k : Str), Q (i, k) ∧
          n = encode k := by arith h𝒦 [hQ]
      simp only [← hQi, exists_eq_left'] at this
      simpa [Ar] using this
    · obtain ⟨m, hm⟩ := hS.dominates arithClosed_reals hSg (f := fun n ↦ n)
        (Ar.eq arithClosed_reals .fst .snd)
      intro hfin
      obtain ⟨B, hB⟩ := ((hfin.preimage
        (encode_injective (α := Str)).injOn).image List.length).bddAbove
      have h1 := hm (max m B) (le_max_left _ _)
      have h2 := hB ⟨g (max m B), ⟨_, rfl⟩, rfl⟩
      exact absurd (h1.trans_le h2) (le_max_right _ _).not_gt
    · have hTβ : T ∈ reals (M.extend _ (hres hβ)).carrier := hββ (hDβ _ hT)
      obtain ⟨m, hm⟩ := hS.eventually_avoids arithClosed_reals hSg (T := {s | encode s ∈ T}) (by
        have h1 : Ar (reals (M.extend _ (hres hβ)).carrier) fun n : ℕ ↦ n ∈ T := by
          simpa [Ar] using hTβ
        exact h1.comp arithClosed_reals (f := fun s : Str ↦ encode s) .encode)
        hTu
      refine ((Set.finite_Iio m).image fun i ↦ encode (g i)).subset ?_
      rintro _ ⟨⟨i, rfl⟩, hi⟩
      exact ⟨i, not_le.mp fun h ↦ hm i h hi, rfl⟩

end Iteration

end TopologyByExample.Forcing.SummableLaver
