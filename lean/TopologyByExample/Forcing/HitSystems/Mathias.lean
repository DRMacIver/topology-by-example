/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HitSystems.Common
public import TopologyByExample.Forcing.Mathias.Basic
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Mathias.Decide
import TopologyByExample.Forcing.Mathias.Pieces
import TopologyByExample.Forcing.OstaszewskiTrees.Tasks
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.TreePoset.Promise
import TopologyByExample.Forcing.HitSystems.MathiasFusion

/-!
# Mathias forcing keeps systems which are hit by single points

Let the conditions of Mathias forcing force a set of countable ordinals to be unbounded for a dense
and countably compact system of neighbourhoods on `ω₁`. A point is a pure limit of a condition if
for each of its neighbourhoods the infinite part of every pure extension can be shrunk so that
members of the neighbourhood can always be put into the set.

Let a finite union of sets of the system be given, and suppose that all one-step extensions of a
condition have pure limits outside it. A subsequence of these limits converges to a point outside
the union, and a fusion shows that this point is a pure limit of a pure extension of the condition.
So the property that all pure extensions have pure extensions with such limits is decided by a pure
extension. It cannot fail at all extensions, since some extension puts a point outside the union
into the set. Hence every condition has a pure extension with such a limit. A fusion with infinite
sets from a countable elementary submodel, which treats countably many neighbourhoods of points
beyond the submodel, settles the set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel PPointLimit TreePoset Mathias

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {T A D X Y Z B W K θ a c n p q r s t x y : ZFSet.{u}}

/-- Below each condition stronger than `q` a member contained in the neighbourhood of `x` with index
`n` can be put into the family. -/
private def PutAt (V : Set ZFSet.{u}) [TransitiveModel V] (T A D x n q : ZFSet.{u}) : Prop :=
  ∀ r ∈ (mathiasPoset V).P, ZFSet.pair r q ∈ (mathiasPoset V).le → ∃ s ∈ (mathiasPoset V).P,
    ZFSet.pair s r ∈ (mathiasPoset V).le ∧ ∃ F ∈ A, Near T x n F ∧ ZFSet.pair s F ∈ D

/-- The point `x` is a pure limit of the condition given by `t` and `X`. -/
private def Lim (V : Set ZFSet.{u}) [TransitiveModel V] (T A D t X x : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega.{u}, ∀ Y ∈ parts V ZFSet.omega, Y ⊆ X → ∃ Z ∈ parts V ZFSet.omega, Z ⊆ Y ∧
    PutAt V T A D x n (code t Z)

/-- Each neighbourhood of `x` is allowed by a pure extension of the condition given by `t` and
`X`. -/
private def Weak (V : Set ZFSet.{u}) [TransitiveModel V] (T A D t X x : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega.{u}, ∃ Z ∈ parts V ZFSet.omega, Z ⊆ X ∧ PutAt V T A D x n (code t Z)

private theorem Lim.mono (h : Lim V T A D t X x) (hYX : Y ⊆ X) : Lim V T A D t Y x :=
  fun n hn Z hZ hZY ↦ h n hn Z hZ fun _ h ↦ hYX (hZY h)

private theorem PutAt.mono (h : PutAt V T A D x n q) (hr : (mathiasPoset V).Le r q) :
    PutAt V T A D x n r :=
  fun w hw hwr ↦ h w hw (ForcingPoset.Le.trans (poset := mathiasPoset V) hwr hr)

private theorem PutAt.wide (h : PutAt V T A D x n q) (hAs : A ⊆ finSets V)
    (hy : ∀ z ∈ aleph1In V, Nb T x n z → Nb T y s z) : PutAt V T A D y s q := fun r hr hrq ↦ by
  obtain ⟨w, hw, hwr, F, hF, hxF, hwF⟩ := h r hr hrq
  exact ⟨w, hw, hwr, F, hF, fun z hz ↦ hy z ((mem_finSets.mp (hAs hF)).1 hz) (hxF z hz), hwF⟩

private theorem mem_nat_parts : X ∈ parts V ZFSet.omega ↔ X ∈ V ∧ IsInfiniteSubOmega X :=
  (mem_parts omega_mem).trans ⟨fun h ↦ ⟨h.1, h.2.2⟩, fun h ↦ ⟨h.1, h.2.1, h.2⟩⟩

private theorem cond_parts (h : Cond V s X) : X ∈ parts V ZFSet.omega :=
  mem_nat_parts.mpr ⟨h.mem, h.inf⟩

private theorem cond_shrink (h : Cond V s X) (hY : Y ∈ parts V ZFSet.omega) (hYX : Y ⊆ X) :
    Cond V s Y :=
  h.shrink (mem_nat_parts.mp hY).1 (mem_nat_parts.mp hY).2 hYX

/-- Members can always be put if this holds for all one-step extensions. -/
private theorem PutAt.join (hD : IsFamily (mathiasPoset V) A D) (hX : Cond V t X)
    (h : ∀ k ∈ X, PutAt V T A D x n (code (snoc t k) (tail (snoc t k) X))) :
    PutAt V T A D x n (code t X) := by
  let E := ZFSet.sep (fun s ↦ ∃ F ∈ A, Near T x n F ∧ ZFSet.pair s F ∈ D) (mathiasPoset V).P
  have hE := predense_join (D := E) hX fun k hk r hr ↦ by
    obtain ⟨s, hs, hsr, h⟩ := h k hk r hr.mem_left hr
    exact ⟨s, ZFSet.mem_sep.mpr ⟨hs, h⟩, s, hs, hsr, .refl hs⟩
  intro r _ hr
  obtain ⟨b, hb, s, hs, hsr, hsb⟩ := hE r hr
  obtain ⟨-, F, hF, hxF, hbF⟩ := ZFSet.mem_sep.mp hb
  exact ⟨s, hs, hsr, F, hF, hxF, hD.down hbF hsb⟩

section Definability

private theorem code_mem_pow (ht : t ∈ V) (hX : X ∈ V) :
    code t X ∈ powersetIn V (finSeqs ZFSet.omega.{u}) :=
  (mem_powersetIn (finSeqs_mem_of_mem omega_mem)).mpr ⟨code_mem ht hX, ZFSet.sep_subset⟩

private theorem definable_putAt (hT : T ∈ V) (hA : A ∈ V) (hD : D ∈ V) :
    Definable3 V (PutAt V T A D) := by
  have hnr := definable_near hT
  have hP := (mathiasPoset V).P_mem
  have hL := (mathiasPoset V).le_mem
  unfold PutAt
  zfdef [hnr]

private theorem definable_isCode : Definable3 V fun q t X ↦ q = code t X :=
  definable_eq_code 0 1 2

private theorem definable_lim (hT : T ∈ V) (hA : A ∈ V) (hD : D ∈ V) :
    Definable3 V (Lim V T A D) := by
  have hpu := definable_putAt hT hA hD
  have hco := definable_isCode (V := V)
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hI := parts_mem hw
  have hF := powersetIn_mem (finSeqs_mem_of_mem hw)
  have h : Definable3 V fun t X x ↦ ∀ n ∈ ZFSet.omega.{u}, ∀ Y ∈ parts V ZFSet.omega, Y ⊆ X →
      ∃ Z ∈ parts V ZFSet.omega, Z ⊆ Y ∧ ∃ q ∈ powersetIn V (finSeqs ZFSet.omega.{u}),
        q = code t Z ∧ PutAt V T A D x n q := by zfdef [hpu, hco]
  refine h.of_iff fun ρ hρ ↦ ?_
  refine forall₂_congr fun n _ ↦ forall₂_congr fun Y _ ↦ imp_congr_right fun _ ↦
    exists_congr fun Z ↦ and_congr_right fun hZ ↦ and_congr_right fun _ ↦ ?_
  exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, code_mem_pow (hρ 0) (trans hI hZ), rfl, h⟩⟩

private theorem definable_weak (hT : T ∈ V) (hA : A ∈ V) (hD : D ∈ V) :
    Definable3 V (Weak V T A D) := by
  have hpu := definable_putAt hT hA hD
  have hco := definable_isCode (V := V)
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hI := parts_mem hw
  have hF := powersetIn_mem (finSeqs_mem_of_mem hw)
  have h : Definable3 V fun t X x ↦ ∀ n ∈ ZFSet.omega.{u}, ∃ Z ∈ parts V ZFSet.omega, Z ⊆ X ∧
      ∃ q ∈ powersetIn V (finSeqs ZFSet.omega.{u}), q = code t Z ∧ PutAt V T A D x n q := by
    zfdef [hpu, hco]
  refine h.of_iff fun ρ hρ ↦ ?_
  refine forall₂_congr fun n _ ↦ exists_congr fun Z ↦ and_congr_right fun hZ ↦
    and_congr_right fun _ ↦ ?_
  exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, code_mem_pow (hρ 0) (trans hI hZ), rfl, h⟩⟩

end Definability

/-- **Convergence.** Suppose that arbitrarily large members `k` of `X` have the properties `G n`,
which become stronger with `n`. Then almost all members of some infinite subset have each of these
properties. -/
private theorem exists_diagonal (hX : X ∈ parts V ZFSet.omega) {G : ZFSet.{u} → ZFSet.{u} → Prop}
    (hG : Definable2 V G) (hGm : ∀ i j : ℕ, i ≤ j → ∀ k, G (zfNat j) k → G (zfNat i) k)
    (hi : ∀ n : ℕ, ∀ i ∈ ZFSet.omega.{u}, ∃ k ∈ X, i ∈ k ∧ G (zfNat n) k) :
    ∃ Y ∈ parts V ZFSet.omega, Y ⊆ X ∧
      ∀ n : ℕ, ∃ i ∈ ZFSet.omega.{u}, ∀ k ∈ Y, i ∈ k → G (zfNat n) k := by
  obtain ⟨hXV, hXi⟩ := mem_nat_parts.mp hX
  obtain ⟨a₀, ha₀⟩ := nonempty_of_inf hXi
  obtain ⟨f, hf, -, hstep⟩ := exists_omega_chain_of_step hXV ha₀
    (Step := fun n k l ↦ k ∈ l ∧ G n l) (by zfdef [hG]) fun n hn k hk ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨l, hl, hkl, h⟩ := hi n k (hXi.1 hk)
      exact ⟨l, hl, hkl, h⟩
  obtain ⟨hfV, hff⟩ := (mem_funsIn omega_mem hXV).mp hf
  have hap (n : ℕ) : apply f (zfNat n) ∈ X := apply_mem_codomain hff (zfNat_mem_omega n)
  choose α hα using fun n : ℕ ↦ mem_omega_iff.mp (hXi.1 (hap n))
  have hmono : StrictMono α := strictMono_nat_of_lt_succ fun n ↦ by
    have := (hstep n).1
    rwa [hα, hα, zfNat_mem_iff] at this
  have hmem {k : ZFSet.{u}} : k ∈ ran f ↔ ∃ n : ℕ, k = zfNat (α n) := by
    refine mem_ran.trans ⟨fun ⟨i, hi⟩ ↦ ?_, fun ⟨n, hn⟩ ↦ ⟨zfNat n, ?_⟩⟩
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hff.1 hi)).1
      exact ⟨n, (apply_eq_of_mem (isFunction_of_isFunc hff) hi).symm.trans (hα n)⟩
    · rw [hn, ← hα]
      exact pair_apply_mem (isFunction_of_isFunc hff)
        ((dom_eq_of_isFunc hff).symm ▸ zfNat_mem_omega n)
  have hs : ran f ⊆ X := fun k hk ↦ by
    obtain ⟨n, rfl⟩ := hmem.mp hk
    exact hα n ▸ hap n
  refine ⟨ran f, mem_nat_parts.mpr ⟨ran_mem hfV, fun _ h ↦ hXi.1 (hs h), fun n hn ↦ ?_⟩, hs,
    fun n ↦ ⟨zfNat (α n), zfNat_mem_omega _, fun k hk hnk ↦ ?_⟩⟩
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨_, hmem.mpr ⟨n + 1, rfl⟩, zfNat_mem_iff.mpr (hmono.le_apply (x := n + 1))⟩
  · obtain ⟨j, rfl⟩ := hmem.mp hk
    have hnj := hmono.lt_iff_lt.mp (zfNat_mem_iff.mp hnk)
    obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_lt hnj
    have := (hstep (n + j)).2
    rw [hα] at this
    exact hGm n (n + j) (Nat.le_add_right _ _) _ this

/-- **One-step extensions.** If all one-step extensions of a condition have pure limits outside a
finite union of sets of the system, then so does a pure extension of the condition. -/
private theorem exists_lim_of_snoc (h : IsDenseSystemIn V T) (hcp : IsCompactIn V T)
    (hT : T ∈ V) (hA : A ∈ V) (hAs : A ⊆ finSets V) (hD : IsFamily (mathiasPoset V) A D)
    (hc : c ∈ codes V) (hX : Cond V t X) (hi : ∀ k ∈ X, ∃ x ∈ aleph1In V, ¬ Cov V T c x ∧
      Lim V T A D (snoc t k) (tail (snoc t k) X) x) :
    ∃ Y ∈ parts V ZFSet.omega, Y ⊆ X ∧ ∃ x ∈ aleph1In V, ¬ Cov V T c x ∧ Lim V T A D t Y x := by
  have hW := aleph1In_mem (M := V)
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hF : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem hw
  have hI := parts_mem hw
  have htV := trans hF hX.seq
  have hXV := hX.mem
  have hl := definable_lim hT hA hD.mem
  have hpu := definable_putAt hT hA hD.mem
  have hco := definable_isCode (V := V)
  have hPF := powersetIn_mem hF
  have hnb := definable_nb hT
  have hsn : Definable2 V fun k v ↦ v = snoc t k :=
    ((PureDelta0.isSnoc 2 0 1).toDefinable2 (M := V) [t] (by simpa using htV)).of_iff
      fun _ _ ↦ Iff.rfl
  have hta : Definable3 V fun W v X ↦ W = tail v X := definable_eq_tail 0 1 2
  let R (k b : ZFSet.{u}) : Prop := k ∈ X ∧ ∃ v ∈ finSeqs ZFSet.omega.{u}, v = snoc t k ∧
    ∃ W ∈ parts V ZFSet.omega, W = tail v X ∧ Lim V T A D v W b
  have hR : Definable2 V R := by unfold R; zfdef [hsn, hta, hl]
  have hnode {k} (hk : k ∈ X) : Cond V (snoc t k) (tail (snoc t k) X) :=
    hX.node (.step .base hk (hX.above k hk))
  obtain ⟨x, hx, hcx, hlim⟩ := h.exists_cluster hcp hT hc hR fun i hi' ↦ by
    obtain ⟨k, hk, hik⟩ := hX.inf.2 i hi'
    obtain ⟨x, hx, hcx, hl⟩ := hi k hk
    exact ⟨k, hX.inf.1 hk, hik, x, hx, hcx, hk, _, (hnode hk).seq, rfl, _,
      cond_parts (hnode hk), rfl, hl⟩
  have hxV := trans hW hx
  -- the properties of `k` which give the neighbourhoods of `x`
  let G (n k : ZFSet.{u}) : Prop := ∃ b ∈ aleph1In V, R k b ∧ ∃ m ∈ ZFSet.omega.{u},
    ∀ y ∈ aleph1In V, Nb T b m y → Nb T x n y
  obtain ⟨Y, hY, hYX, hYG⟩ := exists_diagonal (G := G) (cond_parts hX)
    (by unfold G; zfdef [hR, hnb])
    (fun i j hij k ⟨b, hb, hR, m, hm, h'⟩ ↦ ⟨b, hb, hR, m, hm, fun y hy hby ↦
      h.nb_anti hij (h' y hy hby)⟩) fun n i hi ↦ by
      obtain ⟨k, hk, hik, b, hb, hR, m, hm⟩ := hlim n i hi
      exact ⟨k, hR.1, hik, b, hb, hR, _, zfNat_mem_omega m, fun y _ ↦ hm y⟩
  refine ⟨Y, hY, hYX, x, hx, hcx, fun n hn W hW' hWY ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨i, hi, hiG⟩ := hYG n
  obtain ⟨W₀, hW₀, hW₀i, hW₀W, hbd⟩ := exists_beyond (mem_nat_parts.mp hW').1
    (mem_nat_parts.mp hW').2 hi
  have hW₀X : W₀ ⊆ X := fun _ h ↦ hYX (hWY (hW₀W h))
  have hc₀ := hX.shrink hW₀ hW₀i hW₀X
  have hnV := trans hw hn
  have hS : Definable2 V fun u Z ↦ ∀ k ∈ W₀, u = snoc t k → PutAt V T A D x (zfNat n) (code u Z) :=
    DefinablePred.of_iff (show Definable2 V fun u Z ↦ ∀ k ∈ W₀, u = snoc t k →
      ∃ q ∈ powersetIn V (finSeqs ZFSet.omega.{u}), q = code u Z ∧ PutAt V T A D x (zfNat n) q
        by zfdef [hsn, hco, hpu]) fun ρ hρ ↦ forall₂_congr fun k _ ↦ imp_congr_right fun _ ↦
        ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, code_mem_pow (hρ 0) (hρ 1), rfl, h⟩⟩
  obtain ⟨B, hB, hBW, hBp⟩ := Mathias.fusion hc₀ hS
    (fun u X Y _ hX hY _ hYX h k hk he ↦ (h k hk he).mono (hX.le_shrink hY hYX))
    fun u Z _ hZ hZW ↦ by
      by_cases he : ∃ k ∈ W₀, u = snoc t k
      · obtain ⟨k, hk, rfl⟩ := he
        obtain ⟨b, -, ⟨-, _, -, rfl, _, -, rfl, hl⟩, m, hm, hbx⟩ :=
          hiG k (hWY (hW₀W hk)) (hbd k hk)
        obtain ⟨Z', hZ', hZZ, hp⟩ := hl m hm Z (cond_parts hZ)
          (hZ.subset_tail fun _ h ↦ hW₀X (hZW h))
        exact ⟨Z', cond_shrink hZ hZ' hZZ, hZZ, fun _ _ _ ↦ hp.wide hAs hbx⟩
      · exact ⟨Z, hZ, fun _ h ↦ h, fun k hk h ↦ (he ⟨k, hk, h⟩).elim⟩
  exact ⟨B, cond_parts hB, fun _ h ↦ hW₀W (hBW h), .join hD hB fun k hk ↦
    hBp _ (.step .base hk (hB.above k hk)) k (hBW hk) rfl⟩

/-- **Pure limits.** If the family is unbounded below all conditions, then each condition has a pure
extension with a pure limit outside any given finite union of sets of the system. -/
private theorem exists_lim (h : IsDenseSystemIn V T) (hcp : IsCompactIn V T)
    (hT : T ∈ V) (hA : A ∈ V) (hAs : A ⊆ finSets V) (hA1 : ∀ F ∈ A, {x | x ∈ F}.encard ≤ 1)
    (hD : IsFamily (mathiasPoset V) A D)
    (hl : ∀ q ∈ (mathiasPoset V).P, LateFam T (mathiasPoset V) A D q) (hc : c ∈ codes V)
    (hX : Cond V s X) :
    ∃ Y ∈ parts V ZFSet.omega, Y ⊆ X ∧ ∃ x ∈ aleph1In V, ¬ Cov V T c x ∧ Lim V T A D s Y x := by
  have hW := aleph1In_mem (M := V)
  have hI := parts_mem (N := V) (omega_mem (M := V))
  have hcV := trans codes_mem hc
  have hli := definable_lim hT hA hD.mem
  have hcov := definable_cov hT
  have hF : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem omega_mem
  let Good (t Z : ZFSet.{u}) : Prop := ∃ x ∈ aleph1In V, ¬ Cov V T c x ∧ Lim V T A D t Z x
  have hG : Definable2 V Good := by unfold Good; zfdef [hli, hcov]
  have hGm {t Z Z'} (h : Good t Z) (hZ : Z' ⊆ Z) : Good t Z' :=
    let ⟨x, hx, hcx, hl⟩ := h
    ⟨x, hx, hcx, hl.mono hZ⟩
  let Star (t X : ZFSet.{u}) : Prop := ∀ Y ∈ parts V ZFSet.omega, Y ⊆ X →
    ∃ Z ∈ parts V ZFSet.omega, Z ⊆ Y ∧ Good t Z
  obtain ⟨B, hB, hBX, hdec⟩ := pure_decision hX (R := Star) (by unfold Star; zfdef [hG])
    (fun t X Y _ _ _ _ hYX h Z hZ hZY ↦ h Z hZ fun _ h ↦ hYX (hZY h))
    fun t X _ hX _ hk Y hY hYX ↦ by
      have hcY := cond_shrink hX hY hYX
      have hYV := hcY.mem
      have htV := trans hF hX.seq
      have hsn : Definable2 V fun k v ↦ v = snoc t k :=
        ((PureDelta0.isSnoc 2 0 1).toDefinable2 (M := V) [t] (by simpa using htV)).of_iff
          fun _ _ ↦ Iff.rfl
      obtain ⟨B, hB, hBY, hBG⟩ := Mathias.fusion hcY
        (R := fun u Z ↦ ∀ k ∈ Y, u = snoc t k → Good u Z) (by zfdef [hsn, hG])
        (fun u X Y _ _ _ _ hYX h k hk he ↦ hGm (h k hk he) hYX) fun u Z _ hZ hZY ↦ by
          by_cases he : ∃ k ∈ Y, u = snoc t k
          · obtain ⟨k, hkY, rfl⟩ := he
            obtain ⟨Z', hZ', hZZ, hg⟩ := hk k (hYX hkY) Z (cond_parts hZ)
              (hZ.subset_tail fun _ h ↦ hYX (hZY h))
            exact ⟨Z', cond_shrink hZ hZ' hZZ, hZZ, fun _ _ _ ↦ hg⟩
          · exact ⟨Z, hZ, fun _ h ↦ h, fun k hk h ↦ (he ⟨k, hk, h⟩).elim⟩
      obtain ⟨Z, hZ, hZB, hg⟩ := exists_lim_of_snoc h hcp hT hA hAs hD hc hB fun k hk ↦
        hBG _ (.step .base hk (hB.above k hk)) k (hBY hk) rfl
      exact ⟨Z, hZ, fun _ h ↦ hBY (hZB h), hg⟩
  rcases hdec with hs | hno
  · obtain ⟨Z, hZ, hZB, hg⟩ := hs B (cond_parts hB) fun _ h ↦ h
    exact ⟨Z, hZ, fun _ h ↦ hBX (hZB h), hg⟩
  · have hBP := code_mem_P hB
    obtain ⟨r, hr, hrB, F, hF, hcF, hrF⟩ := hl _ hBP _ hBP (.refl hBP) c hc
    obtain ⟨t, X', hX', rfl, ht, hXB⟩ := cond_of_le hB hrB
    obtain ⟨x, hx, hcx, hFx⟩ := h.exists_point (hAs hF) (hA1 F hF) hc hcF
    refine (hno t X' ht hX' hXB fun Y hY hYX ↦ ⟨Y, hY, fun _ h ↦ h, x, hx, hcx,
      fun n hn Z hZ hZY ↦ ⟨Z, hZ, fun _ h ↦ h, fun q hq hqZ ↦ ⟨q, hq,
        (mathiasPoset V).le_refl q hq, F, hF, fun y hy ↦ hFx y hy ▸ h.2.1 x hx n hn,
        hD.down hrF (ForcingPoset.Le.trans (poset := mathiasPoset V) hqZ
          (hX'.le_shrink (cond_shrink hX' hZ fun _ h ↦ hYX (hZY h)) fun _ h ↦ hYX (hZY h)))⟩⟩⟩).elim

/-- **Reflection.** The infinite part of a condition can be shrunk inside a countable elementary
submodel so that a given neighbourhood of a point beyond the submodel is always allowed. -/
private theorem exists_putAt (hK : Model V θ K) (h : IsDenseSystemIn V T) (hf : IsHitIn 1 V T)
    (hTV : T ∈ V) (hT : T ∈ K) (hA : A ∈ V) (hAs : A ⊆ finSets V) (hD : D ∈ V)
    {E C : ZFSet.{u}} (hE : E ∈ K)
    (hEm : ∀ G ∈ finSets V, ZFSet.pair (ZFSet.pair s X) G ∈ E ↔
      ∃ x ∈ aleph1In V, (x ∈ G ∧ ∀ y ∈ G, y = x) ∧ Weak V T A D s X x)
    (hC : C ∈ K) (hCm : ∀ Y ∈ parts V ZFSet.omega, ∀ x ∈ aleph1In V, ∀ n ∈ ZFSet.omega.{u},
      ZFSet.pair Y (ZFSet.pair s (ZFSet.pair x n)) ∈ C ↔ PutAt V T A D x n (code s Y))
    (hF : finSets V ∈ K) (hI : parts V ZFSet.omega ∈ K) (hsK : s ∈ K) (hXK : X ∈ K)
    (hlim : ∀ c ∈ codes V, ∃ x ∈ aleph1In V, ¬ Cov V T c x ∧ Weak V T A D s X x)
    (ha : a ∈ aleph1In V) (haK : a ∉ Model.height V K) {m : ℕ} :
    ∃ Y ∈ K, Y ∈ parts V ZFSet.omega ∧ Y ⊆ X ∧ PutAt V T A D a (zfNat m) (code s Y) := by
  have hwk := definable_weak hTV hA hD
  have hsV := hK.trans hsK
  have hXV := hK.trans hXK
  have hY : singles V (Weak V T A D s X) ∈ K := hK.sep hF (PureDelta0.pair_mem 1 0 2)
    [ZFSet.pair s X, E] (by simp [hK.pair hsK hXK, hE]) hEm
  obtain ⟨G, hG, hGK, haG⟩ := h.reflect_family hK hT hY
    (hf.hasLimits_singles (singles_mem (by zfdef [hwk])) hlim) ha haK (zfNat_mem_omega m)
  obtain ⟨-, x, hx, ⟨hxG, hGx⟩, hl⟩ := ZFSet.mem_sep.mp hG
  obtain ⟨k, hk⟩ := h.exists_nb_subset (haG x hxG)
  have hxK : x ∈ K := by
    obtain ⟨y, hyK, hy, -⟩ := hK.witness hGK (P := fun y ↦ y = y) (PureDelta0.eq 0 0) []
      (by simp) (fun _ _ ↦ Iff.rfl) ⟨x, hxG, rfl⟩
    exact hGx y hy ▸ hyK
  have hkK : zfNat k ∈ K :=
    hK.countable_subset (hK.omega_mem hT) isCountableIn_omega (zfNat_mem_omega k)
  obtain ⟨Z, hZ, hZX, hZp⟩ := hl _ (zfNat_mem_omega k)
  obtain ⟨Y, hYK, hY, hYX, hYC⟩ := hK.witness hI (P := fun Y ↦ Y ⊆ X ∧
      ZFSet.pair Y (ZFSet.pair s (ZFSet.pair x (zfNat k))) ∈ C)
    ((PureDelta0.subset 0 1).and (PureDelta0.pair_mem 0 2 3))
    [X, ZFSet.pair s (ZFSet.pair x (zfNat k)), C]
    (by simp [hXK, hC, hK.pair hsK (hK.pair hxK hkK)]) (fun _ _ ↦ Iff.rfl)
    ⟨Z, hZ, hZX, (hCm Z hZ x hx _ (zfNat_mem_omega k)).mpr hZp⟩
  exact ⟨Y, hYK, hY, hYX, ((hCm Y hY x hx _ (zfNat_mem_omega k)).mp hYC).wide hAs
    fun y _ ↦ hk y⟩

/-- The stem of a condition can be made longer than a given natural number. -/
private theorem exists_long (hX : Cond V t X) (j : ℕ) :
    ∃ v, Node t X v ∧ ∃ l : ℕ, j < l ∧ dom v = zfNat l := by
  induction j with
  | zero =>
    obtain ⟨k, hk⟩ := nonempty_of_inf hX.inf
    obtain ⟨l, hl⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega hX.seq)
    exact ⟨_, .step .base hk (hX.above k hk), l + 1, l.succ_pos, by
      rw [dom_snoc hX.seq (hX.inf.1 hk), hl]; rfl⟩
  | succ j ih =>
    obtain ⟨v, hv, l, hjl, hl⟩ := ih
    have hc := hX.node hv
    obtain ⟨k, hk⟩ := nonempty_of_inf hc.inf
    exact ⟨_, .step hv (tail_subset _ _ hk) (hc.above k hk), l + 1, Nat.succ_lt_succ hjl, by
      rw [dom_snoc hc.seq (hc.inf.1 hk), hl]; rfl⟩

/-- A family which is unbounded below all conditions can be settled below each condition. -/
private theorem exists_settled_mathias (h : IsDenseSystemIn V T) (hf : IsHitIn 1 V T)
    (hT : T ∈ V) (hA : A ∈ V) (hAs : A ⊆ finSets V) (hA1 : ∀ F ∈ A, {x | x ∈ F}.encard ≤ 1)
    (hD : IsFamily (mathiasPoset V) A D)
    (hl : ∀ q ∈ (mathiasPoset V).P, LateFam T (mathiasPoset V) A D q)
    (hp : p ∈ (mathiasPoset V).P) :
    ∃ q, (mathiasPoset V).Le q p ∧ ∃ β ∈ aleph1In V,
      SettledFam T (mathiasPoset V) A D q β := by
  obtain ⟨s, X, hX, rfl⟩ := mem_mathiasP.mp hp
  have hcp := h.isCompactIn_of_hit le_rfl hf
  have hW := aleph1In_mem (M := V)
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hF : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem hw
  have hPF := powersetIn_mem hF
  have hI := parts_mem hw
  have hfs := finSets_mem (N := V)
  have hpu := definable_putAt hT hA hD.mem
  have hwk := definable_weak hT hA hD.mem
  have hco := definable_isCode (V := V)
  -- the tables of limits and of the pairs allowing a neighbourhood
  let E := ZFSet.pairSep (fun z G ↦ ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ X ∈ parts V ZFSet.omega,
    z = ZFSet.pair t X ∧ ∃ x ∈ aleph1In V, (x ∈ G ∧ ∀ y ∈ G, y = x) ∧ Weak V T A D t X x)
      (ZFSet.prod (finSeqs ZFSet.omega) (parts V ZFSet.omega)) (finSets V)
  have hE : E ∈ V := pairSep_mem (by zfdef [hwk]) (prod_mem hF hI) hfs
  have hEm {t X} (ht : t ∈ finSeqs ZFSet.omega.{u}) (hX : X ∈ parts V ZFSet.omega) :
      ∀ G ∈ finSets V, ZFSet.pair (ZFSet.pair t X) G ∈ E ↔
        ∃ x ∈ aleph1In V, (x ∈ G ∧ ∀ y ∈ G, y = x) ∧ Weak V T A D t X x := by
    refine fun G hG ↦ pair_mem_sep.trans ⟨fun ⟨_, _, t', _, X', _, he, h⟩ ↦ ?_, fun h ↦
      ⟨ZFSet.pair_mem_prod.mpr ⟨ht, hX⟩, hG, t, ht, X, hX, rfl, h⟩⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  let C := ZFSet.pairSep (fun Y z ↦ ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ x ∈ aleph1In V,
    ∃ n ∈ ZFSet.omega.{u}, z = ZFSet.pair t (ZFSet.pair x n) ∧
      ∃ q ∈ powersetIn V (finSeqs ZFSet.omega.{u}), q = code t Y ∧ PutAt V T A D x n q)
    (parts V ZFSet.omega) (ZFSet.prod (finSeqs ZFSet.omega) (ZFSet.prod (aleph1In V) ZFSet.omega))
  have hC : C ∈ V := pairSep_mem (by zfdef [hpu, hco]) hI (prod_mem hF (prod_mem hW hw))
  have hCm {t} (ht : t ∈ finSeqs ZFSet.omega.{u}) : ∀ Y ∈ parts V ZFSet.omega,
      ∀ x ∈ aleph1In V, ∀ n ∈ ZFSet.omega.{u},
        ZFSet.pair Y (ZFSet.pair t (ZFSet.pair x n)) ∈ C ↔ PutAt V T A D x n (code t Y) := by
    refine fun Y hY x hx n hn ↦ pair_mem_sep.trans
      ⟨fun ⟨_, _, t', _, x', _, n', _, he, q, _, hq, h⟩ ↦ ?_, fun h ↦ ⟨hY,
        ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.pair_mem_prod.mpr ⟨hx, hn⟩⟩, t, ht, x, hx, n, hn, rfl,
          _, code_mem_pow (trans hF ht) (trans hI hY), rfl, h⟩⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
    obtain ⟨h2, h3⟩ := ZFSet.pair_inj.mp h2
    rwa [h1, h2, h3, ← hq]
  obtain ⟨θ, K, hK, hk⟩ := exists_model_list (V := V) [T, E, C, finSets V, parts V ZFSet.omega,
    finSeqs ZFSet.omega, X] (by simp [hT, hE, hC, hfs, hI, hF, hX.mem])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hk
  obtain ⟨hTK, hEK, hCK, hfK, hIK, hFK, hXK⟩ := hk
  have hKV : K ∈ V := hK.elem.1
  have hFs := hK.countable_subset hFK isCountableIn_finSeqs_omega
  have hws := hK.countable_subset (hK.omega_mem hTK) isCountableIn_omega
  obtain ⟨e, he, x, m, hx, hxe, β, hβ, hcl⟩ := h.exists_list hT hK.height_mem
  let S := ZFSet.sep (· ∈ K) (parts V X)
  have hSm {Y : ZFSet.{u}} : Y ∈ S ↔ Y ∈ parts V ZFSet.omega ∧ Y ⊆ X ∧ Y ∈ K := by
    rw [ZFSet.mem_sep, mem_parts hX.mem, mem_nat_parts]
    tauto
  -- at a stem of length `l` the first `l` neighbourhoods are treated
  let R (t Y : ZFSet.{u}) : Prop := ∀ j ∈ ZFSet.omega.{u}, (∃ v ∈ ZFSet.omega.{u},
    ZFSet.pair j v ∈ t) → ∀ x ∈ aleph1In V, ∀ n ∈ ZFSet.omega.{u},
      ZFSet.pair j (ZFSet.pair x n) ∈ e → ∃ q ∈ powersetIn V (finSeqs ZFSet.omega.{u}),
        q = code t Y ∧ PutAt V T A D x n q
  have hdom {t j : ZFSet.{u}} (ht : t ∈ finSeqs ZFSet.omega.{u}) :
      (∃ v ∈ ZFSet.omega.{u}, ZFSet.pair j v ∈ t) ↔ j ∈ dom t := by
    refine ⟨fun ⟨v, _, h⟩ ↦ mem_dom.mpr ⟨v, h⟩, fun h ↦ ?_⟩
    obtain ⟨v, h⟩ := mem_dom.mp h
    exact ⟨v, (ZFSet.pair_mem_prod.mp ((finSeqs_isFunc_dom ht).1 h)).2, h⟩
  have hRi {t Y : ZFSet.{u}} (hY : Cond V t Y) : R t Y ↔ ∀ j : ℕ, zfNat j ∈ dom t →
      PutAt V T A D (x j) (zfNat (m j)) (code t Y) := by
    constructor
    · intro h j hj
      obtain ⟨_, _, rfl, h⟩ := h _ (zfNat_mem_omega j) ((hdom hY.seq).mpr hj) _ (hx j).1 _
        (zfNat_mem_omega (m j)) ((hxe j _).mpr rfl)
      exact h
    · intro h j hj hjt y _ n _ hje
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((hxe j _).mp hje)
      exact ⟨_, code_mem_pow (trans hF hY.seq) hY.mem, rfl, h j ((hdom hY.seq).mp hjt)⟩
  obtain ⟨B, hB, hBX, hBR⟩ := fusion_in (S := S) (R := R) hX
    (sep_mem_of_definable (by zfdef) (parts_mem hX.mem)) ZFSet.sep_subset
    (hSm.mpr ⟨cond_parts hX, fun _ h ↦ h, hXK⟩) (fun Y hY n hn ↦ by
      obtain ⟨hY, hYX, hYK⟩ := hSm.mp hY
      let Z := ZFSet.sep (fun k ↦ n ∈ k) Y
      have hZ : Z ∈ K := hK.sep hYK (PureDelta0.mem 1 0) [n] (by simp [hws hn]) fun _ _ ↦ Iff.rfl
      obtain ⟨W, -, hWi, hWY, hWn⟩ := exists_beyond (mem_nat_parts.mp hY).1
        (mem_nat_parts.mp hY).2 hn
      refine ⟨Z, hSm.mpr ⟨mem_nat_parts.mpr ⟨hK.trans hZ, fun k hk ↦
        (mem_nat_parts.mp hY).2.1 (ZFSet.sep_subset hk), fun i hi ↦ ?_⟩,
          fun k hk ↦ hYX (ZFSet.sep_subset hk), hZ⟩, ZFSet.sep_subset,
            fun k hk ↦ (ZFSet.mem_sep.mp hk).2⟩
      obtain ⟨k, hk, hik⟩ := hWi.2 i hi
      exact ⟨k, ZFSet.mem_sep.mpr ⟨hWY hk, hWn k hk⟩, hik⟩)
    (by unfold R; zfdef [hpu, hco])
    (fun t Y Z _ hY hZ _ hZY h ↦ (hRi hZ).mpr fun j hj ↦
      ((hRi hY).mp h j hj).mono (hY.le_shrink hZ hZY))
    fun t Y hY _ hc ↦ by
      obtain ⟨l, htl⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega hc.seq)
      have key (i : ℕ) : ∃ Z ∈ S, Z ⊆ Y ∧ ∀ j < i,
          PutAt V T A D (x j) (zfNat (m j)) (code t Z) := by
        induction i with
        | zero => exact ⟨Y, hY, fun _ h ↦ h, by simp⟩
        | succ i ih =>
          obtain ⟨Z, hZ, hZY, hZp⟩ := ih
          obtain ⟨hZi, hZX, hZK⟩ := hSm.mp hZ
          have hcZ := cond_shrink hc hZi hZY
          obtain ⟨Z', hZK', hZi', hZZ, hZp'⟩ := exists_putAt hK h hf hT hTK hA hAs hD.mem hEK
            (hEm hc.seq hZi) hCK (hCm hc.seq) hfK hIK (hFs hc.seq) hZK (fun c hcc ↦ by
              obtain ⟨W, hW, hWZ, y, hy, hcy, hly⟩ :=
                exists_lim h hcp hT hA hAs hA1 hD hl hcc hcZ
              refine ⟨y, hy, hcy, fun n hn ↦ ?_⟩
              obtain ⟨W', hW', hWW, hp⟩ := hly n hn W hW fun _ h ↦ h
              exact ⟨W', hW', fun _ h ↦ hWZ (hWW h), hp⟩) (hx i).1 (hx i).2 (m := m i)
          refine ⟨Z', hSm.mpr ⟨hZi', fun _ h ↦ hZX (hZZ h), hZK'⟩, fun _ h ↦ hZY (hZZ h),
            fun j hj ↦ ?_⟩
          rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj | rfl
          · exact (hZp j hj).mono (hcZ.le_shrink (cond_shrink hcZ hZi' hZZ) hZZ)
          · exact hZp'
      obtain ⟨Z, hZ, hZY, hZp⟩ := key l
      exact ⟨Z, hZ, hZY, (hRi (cond_shrink hc (hSm.mp hZ).1 hZY)).mpr fun j hj ↦
        hZp j (zfNat_mem_iff.mp (htl ▸ hj))⟩
  refine ⟨code s B, hX.le_shrink hB hBX, β, hβ, fun a ha hβa n hn r hr hrB ↦ ?_⟩
  obtain ⟨j, hj⟩ := hcl a ha hβa n hn
  obtain ⟨t, Y, hY, rfl, ht, hYB⟩ := cond_of_le hB hrB
  obtain ⟨v, hv, l, hjl, hvl⟩ := exists_long hY j
  have hvB := ht.trans hv hYB
  have hcv := hY.node hv
  have hcB := hB.node hvB
  obtain ⟨w, hw', hwv, F, hF, hxF, hwF⟩ := (hRi hcB).mp (hBR v hvB) j
    (hvl ▸ zfNat_mem_iff.mpr hjl) _ (code_mem_P hcv) (hcB.le_shrink hcv (tail_mono hYB))
  exact ⟨w, hw', ForcingPoset.Le.trans (poset := mathiasPoset V) hwv
    (code_le_code hY hcv hv (tail_subset _ _)), F, hF, fun b hb ↦ hj b (hxF b hb), hwF⟩

/-- **Preservation.** Mathias forcing keeps systems which are hit by single points. -/
theorem isHitIn_mathias {M : CTM.{u}} (hT : T ∈ M.carrier) (h : IsDenseSystemIn M.carrier T)
    (hf : IsHitIn 1 M.carrier T) {G : Set ZFSet.{u}} (hG : IsGeneric (mathiasPoset M.carrier) G) :
    IsHitIn 1 (M.extend _ hG).carrier T :=
  isHitIn_extend_of_late hG (proper_preserves_aleph1 M _ mathiasPoset_isProper hG) hT
    fun _ hA hAs hA1 _ hD hl _ hp ↦ exists_settled_mathias h hf hT hA hAs hA1 hD hl hp

end TopologyByExample.Forcing.SubOstaszewski
