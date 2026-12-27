/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarQSet.Labelled
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.CanjarIteration.Ground
import TopologyByExample.Forcing.CanjarIteration.Ultrafilter
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.RandomTreeIteration.Runs
import TopologyByExample.Forcing.Sequence.Binary

/-!
# An unbounded family with labels

Suppose that a sequence of `ℵ₁` points of the Cantor space escapes all codes of the model, with
labels. For a point `x` let `g(n)` be the least `m ≥ n` such that `x(m) = 1`. For every code in the
model some such function is infinitely often above all total relations of the code. Under the
continuum hypothesis a recursion of length `ω₁` gives an increasing family of monotone functions
that is unbounded with labels.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CanjarQSet

open TransitiveModel CanjarIteration

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- The pairs `(n, v)` such that `v` is less than the least `m ≥ n` at which the point with index
`ξ` has the value one. -/
private def Gap (d : EscapeData.{u}) (ξ n v : ZFSet.{u}) : Prop :=
  ∃ x ∈ d.L, ZFSet.pair ξ x ∈ d.l ∧ ∃ m ∈ ZFSet.omega.{u}, v ∈ m ∧ n ⊆ m ∧
    ZFSet.pair m (zfNat 1) ∈ x ∧ ∀ i ∈ m, n ⊆ i → ZFSet.pair i ∅ ∈ x

private noncomputable def gaps (d : EscapeData.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ ∃ ξ ∈ d.W, ∃ n ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u},
    p = ZFSet.pair ξ (ZFSet.pair n v) ∧ Gap d ξ n v)
      (ZFSet.prod d.W (ZFSet.prod ZFSet.omega ZFSet.omega))

private theorem mem_gaps {d : EscapeData.{u}} {ξ n v : ZFSet.{u}} :
    ZFSet.pair ξ (ZFSet.pair n v) ∈ gaps d ↔
      ξ ∈ d.W ∧ n ∈ ZFSet.omega ∧ v ∈ ZFSet.omega ∧ Gap d ξ n v := by
  refine ZFSet.mem_sep.trans ⟨?_, fun ⟨hξ, hn, hv, h⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr
    ⟨hξ, ZFSet.pair_mem_prod.mpr ⟨hn, hv⟩⟩, ξ, hξ, n, hn, v, hv, rfl, h⟩⟩
  rintro ⟨-, ξ', hξ, n', hn, v', hv, he, h⟩
  obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
  obtain ⟨h2, h3⟩ := ZFSet.pair_inj.mp h2
  subst h1 h2 h3
  exact ⟨hξ, hn, hv, h⟩

private theorem gaps_mem {d : EscapeData.{u}} (hd : d.In N) : gaps d ∈ N := by
  have hW := hd.W
  have hL := hd.L
  have hl := hd.l
  have h1 : zfNat.{u} 1 ∈ N := trans omega_mem (zfNat_mem_omega 1)
  refine sep_mem' (prod_mem hW (prod_mem omega_mem omega_mem)) ?_
  unfold Gap
  definable_terms

/-- The gaps catch the rows, with labels. -/
private theorem catches_gaps {d : EscapeData.{u}} (hd : d.In N) (h : d.Escapes N) {k : ZFSet.{u}}
    (hk : k ∈ ZFSet.omega) : CatchesLabelled d.W d.Z d.F (gaps d) (starts N k) N := by
  intro Y hY hYs hu
  obtain ⟨η, y, hηy, s, hs, hdense⟩ := h.exists_dense hd hY hYs hu
  obtain ⟨l, hl⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega (rndBinSeqs_subset_finSeqs hs))
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  have hn := zfNat_mem_omega.{u} (max k l)
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  refine ⟨η, y, hηy, ZFSet.prod {zfNat (max k l)} ZFSet.omega, ZFSet.mem_sep.mpr
    ⟨(mem_powersetIn (prod_mem hω hω)).mpr ⟨prod_mem (singleton_mem (trans hω hn)) hω,
      fun z hz ↦ ?_⟩, _, hn, zfNat_subset_iff.mpr (le_max_left k l), fun m hm ↦
        ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, hm⟩, fun z hz ↦ ?_⟩,
          fun O hO ha z hz ↦ ?_⟩
  all_goals obtain ⟨n, hn', m, hm, rfl⟩ := ZFSet.mem_prod.mp hz
  all_goals obtain rfl := ZFSet.mem_singleton.mp hn'
  · exact ZFSet.pair_mem_prod.mpr ⟨hn, hm⟩
  · exact ⟨m, hm, rfl⟩
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨t, ht, hst, hmt, htc⟩ := extend_const_mem_rndBinSeqs hs (zfNat_mem_iff.mpr zero_lt_two)
    (max (max k l) (m + 1))
  obtain ⟨p, hp⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega (rndBinSeqs_subset_finSeqs ht))
  obtain ⟨t', ht', htt', hmt', htc'⟩ := extend_const_mem_rndBinSeqs ht (zfNat_mem_iff.mpr
    one_lt_two)
    (p + 1)
  rw [hp] at hmt htc' htc
  have hmp := zfNat_subset_iff.mp hmt
  obtain ⟨ξ, x, y', h1, h2, htx, h3⟩ := hdense O hO ha t' ht' (hst.trans htt')
  refine ⟨ξ, y', h1, mem_gaps.mpr ⟨(ZFSet.pair_mem_prod.mp (hYs h1)).1, hn, hm, x,
    (ZFSet.pair_mem_prod.mp (hd.func.1 h2)).2, h2, zfNat p, zfNat_mem_omega p,
    zfNat_mem_iff.mpr (by omega), zfNat_subset_iff.mpr (by omega),
    htx (htc' _ (hmt' (zfNat_mem_iff.mpr p.lt_succ_self)) (ZFSet.mem_irrefl _)),
    fun i hi hni ↦ htx (htt' (htc i hi fun his ↦ ?_))⟩, h3⟩
  rw [hl] at his
  exact ZFSet.mem_irrefl _ (hni (zfNat_subset_iff.mpr (le_max_right k l) his))

/-- For each code in the model some function in the model is infinitely often above all its total
relations. -/
private theorem exists_function {d : EscapeData.{u}} (hd : d.In N) (hW : d.W = aleph1In N)
    (hL : ∀ x ∈ d.L, IsFunction x) (h : d.Escapes N) {D : ZFSet.{u}} (hD : D ∈ N) :
    ∃ g ∈ omegaFunsIn N, ∀ y ∈ d.Z,
      (∀ n ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u}, At d.F D y n v) →
        ∀ m ∈ ZFSet.omega.{u}, ∃ n ∈ ZFSet.omega.{u}, m ⊆ n ∧ ∃ v ∈ ZFSet.omega.{u},
          At d.F D y n v ∧ ∃ b ∈ ZFSet.omega.{u}, ZFSet.pair n b ∈ g ∧ v ∈ b := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  obtain ⟨ρ, hρ, hh⟩ := LabelledUnbounded.of_catches (N₀ := N) hd.Z hd.F (gaps_mem hd)
    (fun k hk ↦ hW ▸ catches_gaps hd h hk) D hD
  have hρN := trans aleph1In_mem hρ
  have hB := gaps_mem hd
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable (I := ZFSet.omega) (B := ZFSet.omega)
    (P := fun n b ↦ ∀ v ∈ ZFSet.omega.{u}, ZFSet.pair ρ (ZFSet.pair n v) ∈ gaps d → v ∈ b) hω hω
    (by
      unfold Definable2
      definable_terms) fun n hn ↦ by
      by_cases hv : ∃ v, ZFSet.pair ρ (ZFSet.pair n v) ∈ gaps d
      · obtain ⟨v, hv⟩ := hv
        obtain ⟨-, -, -, x, hxL, hx, m, hm, -, hnm, hmx, hmi⟩ := mem_gaps.mp hv
        refine ⟨m, hm, fun v' _ hv' ↦ ?_⟩
        obtain ⟨-, -, -, x', -, hx', m', hm', hvm', hnm', hmx', hmi'⟩ := mem_gaps.mp hv'
        obtain rfl := (isFunction_of_isFunc hd.func).2 _ _ _ hx hx'
        have hne {a : ZFSet.{u}} (h : ZFSet.pair a (zfNat 1) ∈ x) (h' : ZFSet.pair a ∅ ∈ x) :
            False := zfNat_zero_ne_zfNat_one ((hL x hxL).2 _ _ _ h' h)
        rcases (isOrdinal_omega.mem hm).mem_trichotomous (isOrdinal_omega.mem hm') with h | rfl | h
        · exact (hne hmx (hmi' m h hnm)).elim
        · exact hvm'
        · exact (hne hmx' (hmi m' h hnm')).elim
      · exact ⟨∅, ZFSet.omega_zero, fun v _ h ↦ (hv ⟨v, h⟩).elim⟩
  refine ⟨g, (mem_funsIn hω hω).mpr ⟨hg, hgf⟩, fun y hy ht m hm ↦ ?_⟩
  obtain ⟨n, hn, hmn, v, hv, ha, hB'⟩ := hh y hy ht m hm
  exact ⟨n, hn, hmn, v, hv, ha, _, apply_mem_codomain hgf hn, pair_apply_mem
    (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ hn), hgs n hn v hv hB'⟩

/-- The function `h` is monotone. -/
private def Mono (h : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u}, n ⊆ k → ∀ a ∈ ZFSet.omega.{u},
    ∀ b ∈ ZFSet.omega.{u}, ZFSet.pair n a ∈ h → ZFSet.pair k b ∈ h → a ⊆ b

/-- Every function on `ω` has a monotone upper bound. -/
private theorem exists_mono {h : ZFSet.{u}} (hh : h ∈ omegaFunsIn N) : ∃ h' ∈ omegaFunsIn N,
    Mono h' ∧ ∀ n ∈ ZFSet.omega.{u}, ∀ a ∈ ZFSet.omega.{u}, ZFSet.pair n a ∈ h →
      ∀ b ∈ ZFSet.omega.{u}, ZFSet.pair n b ∈ h' → a ⊆ b := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  obtain ⟨hhN, hhf⟩ := (mem_funsIn hω hω).mp hh
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable (I := ZFSet.omega) (B := ZFSet.omega)
    (P := fun n b ↦ (∀ i ∈ insert n n, ∀ a ∈ ZFSet.omega.{u}, ZFSet.pair i a ∈ h → a ⊆ b) ∧
      ∀ x ∈ b, ∃ i ∈ insert n n, ∃ a ∈ ZFSet.omega.{u}, ZFSet.pair i a ∈ h ∧ x ∈ a) hω hω
    (by
      unfold Definable2
      definable_terms) fun n hn ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      induction n with
      | zero =>
        obtain ⟨a, ha, hu⟩ := hhf.2 _ hn
        have haω := (ZFSet.pair_mem_prod.mp (hhf.1 ha)).2
        refine ⟨a, haω, fun i hi b _ hb ↦ ?_, fun x hx ↦
          ⟨_, ZFSet.mem_insert _ _, a, haω, ha, hx⟩⟩
        obtain rfl := (ZFSet.mem_insert_iff.mp hi).resolve_right (ZFSet.notMem_empty i)
        exact hu b hb ▸ fun _ h ↦ h
      | succ n ih =>
        obtain ⟨b, hb, h1, h2⟩ := ih (zfNat_mem_omega n)
        obtain ⟨a, ha, hu⟩ := hhf.2 _ hn
        have haω := (ZFSet.pair_mem_prod.mp (hhf.1 ha)).2
        obtain ⟨a', rfl⟩ := mem_omega_iff.mp haω
        obtain ⟨b', rfl⟩ := mem_omega_iff.mp hb
        refine ⟨_, zfNat_mem_omega (max a' b'), fun i hi c hc hic ↦ ?_, fun x hx ↦ ?_⟩
        · rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
          · exact hu c hic ▸ zfNat_subset_iff.mpr (le_max_left _ _)
          · exact (h1 i hi c hc hic).trans (zfNat_subset_iff.mpr (le_max_right _ _))
        · rcases max_choice a' b' with he | he <;> rw [he] at hx
          · exact ⟨_, ZFSet.mem_insert _ _, _, haω, ha, hx⟩
          · obtain ⟨i, hi, h⟩ := h2 x hx
            exact ⟨i, ZFSet.mem_insert_of_mem _ hi, h⟩
  have hval {n b : ZFSet.{u}} (hn : n ∈ ZFSet.omega) (hb : ZFSet.pair n b ∈ g) :=
    apply_eq_of_mem (isFunction_of_isFunc hgf) hb ▸ hgs n hn
  refine ⟨g, (mem_funsIn hω hω).mpr ⟨hg, hgf⟩, fun n hn k hk hnk a _ b _ hna hkb x hx ↦ ?_,
    fun n hn a ha hna b _ hnb ↦ (hval hn hnb).1 n (ZFSet.mem_insert _ _) a ha hna⟩
  obtain ⟨i, hi, c, hc, hic, hxc⟩ := (hval hn hna).2 x hx
  refine (hval hk hkb).1 i ?_ c hc hic hxc
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  exact zfNat_subset_iff.mpr (Nat.succ_le_succ (zfNat_subset_iff.mp hnk)) hi

/-- Under the continuum hypothesis a sequence of functions has an increasing sequence of monotone
upper bounds modulo finite sets. -/
private theorem exists_scale_above {f : ZFSet.{u}} (hf : f ∈ N)
    (hff : ZFSet.IsFunc (aleph1In N) (omegaFunsIn N) f) : ∃ T ∈ N,
    ZFSet.IsFunc (aleph1In N) (omegaFunsIn N) T ∧
    (∀ η ∈ aleph1In N, ∀ ξ ∈ η, Below (apply T ξ) (apply T η)) ∧
    ∀ η ∈ aleph1In N, Below (apply f η) (apply T η) ∧ Mono (apply T η) := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have h1 : aleph1In N ∈ N := aleph1In_mem
  have hF : omegaFunsIn N ∈ N := funsIn_mem hω hω
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  have hval {F ξ : ZFSet.{u}} (hFf : ZFSet.IsFunc (aleph1In N) (omegaFunsIn N) F)
      (hξ : ξ ∈ aleph1In N) : ZFSet.pair ξ (apply F ξ) ∈ F :=
    pair_apply_mem (isFunction_of_isFunc hFf) ((dom_eq_of_isFunc hFf).symm ▸ hξ)
  obtain ⟨T, hT, hTf, hTs⟩ := exists_recursion_of_definable
    (R := fun η r h ↦ Step (omegaFunsIn N) f η r h ∧ Mono h) h1 isOrdinal_aleph1In hF
    (apply_mem_codomain hff h01) (definable_and (definable_step hF hf) (by
      unfold Mono
      definable_terms))
  have key (η : ZFSet.{u}) (hη : η ∈ aleph1In N) : Step (omegaFunsIn N) f η (restrict T η)
      (apply T η) ∧ Mono (apply T η) := by
    obtain ⟨h, hh, h2, h3⟩ := exists_next hη hT hTf hf hff
    obtain ⟨h', hh', hm, hle⟩ := exists_mono hh
    have hb {g : ZFSet.{u}} (hg : Below g h) : Below g h' := by
      obtain ⟨m, hm, hg⟩ := hg
      refine ⟨m, hm, fun n hn hmn a ha hna b hb hnb ↦ ?_⟩
      have hhf := ((mem_funsIn hω hω).mp hh).2
      have hn' := apply_mem_codomain hhf hn
      have hnh : ZFSet.pair n (apply h n) ∈ h :=
        pair_apply_mem (isFunction_of_isFunc hhf) ((dom_eq_of_isFunc hhf).symm ▸ hn)
      exact hle n hn _ hn' hnh b hb hnb (hg n hn hmn a ha hna _ hn' hnh)
    exact hTs η hη ⟨h', hh', ⟨fun ξ hξ g hg hξg ↦ hb (h2 ξ hξ g hg (mem_restrict.mp hξg).1),
      fun g hg hηg ↦ hb (h3 g hg hηg)⟩, hm⟩
  refine ⟨T, hT, hTf, fun η hη ξ hξ ↦ ?_, fun η hη ↦ ⟨(key η hη).1.2 _
    (apply_mem_codomain hff hη) (hval hff hη), (key η hη).2⟩⟩
  have hξ1 : ξ ∈ aleph1In N := isOrdinal_aleph1In.isTransitive _ hη hξ
  exact (key η hη).1.1 ξ hξ _ (apply_mem_codomain hTf hξ1)
    (mem_restrict.mpr ⟨hval hTf hξ1, ξ, hξ, _, rfl⟩)

/-- Under the continuum hypothesis an escaping sequence gives an increasing family of monotone
functions which is unbounded with labels. The sections of `B` are the sets below the graphs. -/
theorem exists_labelled_family (hCH : CHIn N) {d : EscapeData.{u}} (hd : d.In N)
    (hW : d.W = aleph1In N) (hL : ∀ x ∈ d.L, IsFunction x) (h : d.Escapes N)
    (hFc : IsCountableIn N d.F) :
    ∃ B ∈ N, LabelledUnbounded N (aleph1In N) B d.Z d.F ∧ Increasing (aleph1In N) B ∧
      (∀ ξ n v w, w ∈ v → ZFSet.pair ξ (ZFSet.pair n v) ∈ B →
        ZFSet.pair ξ (ZFSet.pair n w) ∈ B) ∧
      (∀ ξ n k v, k ∈ ZFSet.omega → n ⊆ k → ZFSet.pair ξ (ZFSet.pair n v) ∈ B →
        ZFSet.pair ξ (ZFSet.pair k v) ∈ B) ∧
      ∃ T ∈ N, ZFSet.IsFunc (aleph1In N) (omegaFunsIn N) T ∧ ∀ ξ n v,
        ZFSet.pair ξ (ZFSet.pair n v) ∈ B → ξ ∈ aleph1In N ∧ v ∈ apply (apply T ξ) n := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have h1 : aleph1In N ∈ N := aleph1In_mem
  have hF : omegaFunsIn N ∈ N := funsIn_mem hω hω
  have hZN := hd.Z
  have hFN := hd.F
  have hX := prod_mem hω (prod_mem hω hFN)
  obtain ⟨C, hC, henum⟩ := exists_enumeration hCH hX (isCountableIn_prod hω (prod_mem hω hFN)
    isCountableIn_omega (isCountableIn_prod hω hFN isCountableIn_omega hFc))
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (I := aleph1In N) (B := omegaFunsIn N)
    (P := fun α g ↦ ∀ y ∈ d.Z, (∀ n ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u},
        ∃ O ∈ d.F, (∀ k ∈ O, k ∉ y) ∧ ZFSet.pair α (ZFSet.pair n (ZFSet.pair v O)) ∈ C) →
      ∀ m ∈ ZFSet.omega.{u}, ∃ n ∈ ZFSet.omega.{u}, m ⊆ n ∧ ∃ v ∈ ZFSet.omega.{u},
        (∃ O ∈ d.F, (∀ k ∈ O, k ∉ y) ∧ ZFSet.pair α (ZFSet.pair n (ZFSet.pair v O)) ∈ C) ∧
          ∃ b ∈ ZFSet.omega.{u}, ZFSet.pair n b ∈ g ∧ v ∈ b) h1 hF (by
      unfold Definable2
      definable_terms) fun α hα ↦ by
      have hαN := trans h1 hα
      let D := ZFSet.sep (fun x ↦ ZFSet.pair α x ∈ C)
        (ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega d.F))
      have hD : D ∈ N := by
        refine sep_mem' hX ?_
        definable_terms
      have hAt {y n v : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) (hv : v ∈ ZFSet.omega.{u}) :
          At d.F D y n v ↔ ∃ O ∈ d.F, (∀ k ∈ O, k ∉ y) ∧
            ZFSet.pair α (ZFSet.pair n (ZFSet.pair v O)) ∈ C :=
        exists_congr fun O ↦ and_congr_right fun hO ↦ and_congr_right fun _ ↦
          ZFSet.mem_sep.trans (and_iff_right (ZFSet.pair_mem_prod.mpr
            ⟨hn, ZFSet.pair_mem_prod.mpr ⟨hv, hO⟩⟩))
      obtain ⟨g, hg, hgs⟩ := exists_function hd hW hL h hD
      refine ⟨g, hg, fun y hy ht m hm ↦ ?_⟩
      obtain ⟨n, hn, hmn, v, hv, ha, hb⟩ := hgs y hy (fun n hn ↦
        let ⟨v, hv, ha⟩ := ht n hn; ⟨v, hv, (hAt hn hv).mpr ha⟩) m hm
      exact ⟨n, hn, hmn, v, hv, (hAt hn hv).mp ha, hb⟩
  obtain ⟨T, hT, hTf, hTi, hTb⟩ := exists_scale_above hf hff
  have hfn {F ξ : ZFSet.{u}} (hF : ZFSet.IsFunc (aleph1In N) (omegaFunsIn N) F)
      (hξ : ξ ∈ aleph1In N) := ((mem_funsIn hω hω).mp (apply_mem_codomain hF hξ)).2
  have hval {F ξ a b : ZFSet.{u}} (hFf : ZFSet.IsFunc a b F) (hξ : ξ ∈ a) :
      ZFSet.pair ξ (apply F ξ) ∈ F :=
    pair_apply_mem (isFunction_of_isFunc hFf) ((dom_eq_of_isFunc hFf).symm ▸ hξ)
  let B := ZFSet.sep (fun x ↦ ∃ ξ ∈ aleph1In N, ∃ n ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u},
    x = ZFSet.pair ξ (ZFSet.pair n v) ∧ ∃ g ∈ omegaFunsIn N, ZFSet.pair ξ g ∈ T ∧
      ∃ b ∈ ZFSet.omega.{u}, ZFSet.pair n b ∈ g ∧ v ∈ b)
    (ZFSet.prod (aleph1In N) (ZFSet.prod ZFSet.omega ZFSet.omega))
  have hB : B ∈ N := by
    refine sep_mem' (prod_mem h1 (prod_mem hω hω)) ?_
    definable_terms
  have hBm {ξ n v : ZFSet.{u}} : ZFSet.pair ξ (ZFSet.pair n v) ∈ B ↔ ξ ∈ aleph1In N ∧
      n ∈ ZFSet.omega.{u} ∧ v ∈ apply (apply T ξ) n := by
    refine ZFSet.mem_sep.trans ⟨?_, fun ⟨hξ, hn, hv⟩ ↦ ?_⟩
    · rintro ⟨-, ξ', hξ, n', hn, v', -, he, g, hg, hξg, b, -, hnb, hvb⟩
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
      obtain ⟨h2, h3⟩ := ZFSet.pair_inj.mp h2
      subst h1 h2 h3
      refine ⟨hξ, hn, ?_⟩
      rwa [apply_eq_of_mem (isFunction_of_isFunc hTf) hξg,
        apply_eq_of_mem (isFunction_of_isFunc ((mem_funsIn hω hω).mp hg).2) hnb]
    · have hb := apply_mem_codomain (hfn hTf hξ) hn
      have hv' := isOrdinal_omega.isTransitive _ hb hv
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, ZFSet.pair_mem_prod.mpr ⟨hn, hv'⟩⟩, ξ, hξ, n, hn, v, hv',
        rfl, _, apply_mem_codomain hTf hξ, hval hTf hξ, _, hb, hval (hfn hTf hξ) hn, hv⟩
  refine ⟨B, hB, fun D hD ↦ ?_, fun ξ hξ η hη hlt ↦ ?_, fun ξ n v w hwv h ↦ ?_,
    fun ξ n k v hk hnk h ↦ ?_, T, hT, hTf, fun ξ n v h ↦ ⟨(hBm.mp h).1, (hBm.mp h).2.2⟩⟩
  · obtain ⟨α, hα, hαD⟩ := henum _ (inter_mem hD hX) fun _ h ↦ (ZFSet.mem_inter.mp h).2
    have hAt {y n v : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) (hv : v ∈ ZFSet.omega.{u}) :
        At d.F D y n v ↔ ∃ O ∈ d.F, (∀ k ∈ O, k ∉ y) ∧
          ZFSet.pair α (ZFSet.pair n (ZFSet.pair v O)) ∈ C :=
      exists_congr fun O ↦ and_congr_right fun hO ↦ and_congr_right fun _ ↦
        ((hαD _).trans (ZFSet.mem_inter.trans (and_iff_left (ZFSet.pair_mem_prod.mpr
          ⟨hn, ZFSet.pair_mem_prod.mpr ⟨hv, hO⟩⟩)))).symm
    refine ⟨α, hα, fun y hy ht m hm ↦ ?_⟩
    obtain ⟨k, hk, hkb⟩ := (hTb α hα).1
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨b, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨n, hn, hmn, v, hv, ha, c, hc, hnc, hvc⟩ := hfs α hα y hy (fun n hn ↦
      let ⟨v, hv, ha⟩ := ht n hn; ⟨v, hv, (hAt hn hv).mp ha⟩) _ (zfNat_mem_omega (max a b))
    have hn' := apply_mem_codomain (hfn hTf hα) hn
    exact ⟨n, hn, (zfNat_subset_iff.mpr (le_max_left a b)).trans hmn, v, hv, (hAt hn hv).mpr ha,
      hBm.mpr ⟨hα, hn, (isOrdinal_omega.mem hn').isTransitive _
        (hkb n hn ((zfNat_subset_iff.mpr (le_max_right a b)).trans hmn) c hc hnc _ hn'
          (hval (hfn hTf hα) hn)) hvc⟩⟩
  · obtain ⟨m, hm, h⟩ := hTi η hη ξ hlt
    refine ⟨m, hm, fun n hn hmn v hv ↦ hBm.mpr ⟨hη, hn, ?_⟩⟩
    have hb := apply_mem_codomain (hfn hTf hη) hn
    exact (isOrdinal_omega.mem hb).isTransitive _ (h n hn hmn _
      (apply_mem_codomain (hfn hTf hξ) hn) (hval (hfn hTf hξ) hn) _ hb (hval (hfn hTf hη) hn))
        (hBm.mp hv).2.2
  · obtain ⟨hξ, hn, hv⟩ := hBm.mp h
    exact hBm.mpr ⟨hξ, hn, (isOrdinal_omega.mem
      (apply_mem_codomain (hfn hTf hξ) hn)).isTransitive _ hv hwv⟩
  · obtain ⟨hξ, hn, hv⟩ := hBm.mp h
    exact hBm.mpr ⟨hξ, hk, (hTb ξ hξ).2 n hn k hk hnk _ (apply_mem_codomain (hfn hTf hξ) hn) _
      (apply_mem_codomain (hfn hTf hξ) hk) (hval (hfn hTf hξ) hn) (hval (hfn hTf hξ) hk) hv⟩

end TopologyByExample.Forcing.CanjarQSet
