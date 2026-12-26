/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoveredNodes.TwoSteps
import TopologyByExample.Forcing.CoveredNodes.Delta
import TopologyByExample.Forcing.IndependentSplitting.Covering
import TopologyByExample.Forcing.IndependentSplitting.Stationary
import TopologyByExample.Forcing.Internal.FiniteBound
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.SouslinPair.Coherent

/-!
# Families of finite blocks with few traces

An uncountable family of finite sets of countable ordinals has an uncountable subfamily which
consists of a root and of pairwise disjoint blocks, where each block lies below all later ones. The
elements of the blocks are numbered by the natural numbers less than some `m`.

Let `R` be a tree order. We thin the family further such that, for each countable ordinal `γ`, the
blocks with index at least `γ` have only countably many traces on the blocks below `γ`. For two
numbers `i` and `j` there are two cases. If in some uncountable subfamily no element with number `i`
is below an element with number `j` of a later block, then the traces are empty. Otherwise suppose
that uncountably many blocks have different traces. If the element `x` with number `i` in the block
`ξ` is below the element with number `j` in the block `ξ'`, then the trace of the second element is
the set of the predecessors of `x`. So this trace is determined by `ξ`, and an uncountable subfamily
avoids this.

* `exists_sparse`: uncountable sets which avoid a relation with bounded sections.
* `exists_blocks`: the root and the blocks.
* `IsBlocks.exists_few`: the subfamily with countably many traces.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel Runs IndependentSplitting

variable {N : Set ZFSet.{u}} [TransitiveModel N] {R ρ K I g : ZFSet.{u}} {m : ℕ}

/-- **Sparse sets.** Let `Bad` be a relation such that for each `k` the set of all `l` with
`Bad k l` is bounded. Then an unbounded set has an unbounded subset such that `Bad k l` fails for
`k ∈ l` in it. -/
theorem exists_sparse (hI : I ∈ N) (hIs : I ⊆ aleph1In N) (hIu : IsCofinalAleph1In N I)
    {Bad : ZFSet.{u} → ZFSet.{u} → Prop} (hBad : Definable2 N Bad)
    (h : ∀ k ∈ I, ∃ β ∈ aleph1In N, ∀ l ∈ I, Bad k l → l ∈ β) :
    ∃ Z ∈ N, Z ⊆ I ∧ IsCofinalAleph1In N Z ∧ ∀ k ∈ Z, ∀ l ∈ Z, k ∈ l → ¬ Bad k l := by
  have hO := aleph1In_mem (M := N)
  have ho := isOrdinal_aleph1In (M := N)
  have hlim := (isLimitOrdinal_aleph1In (M := N)).2.2
  obtain ⟨h', hh, hhf, hhs⟩ := exists_selector_of_definable hO hI (P := fun δ k ↦ δ ∈ k)
    (by zfdef) fun δ hδ ↦ hIu δ hδ
  have hhi := isFunction_of_isFunc hhf
  have hhm {δ} (hδ : δ ∈ aleph1In N) := apply_mem_codomain hhf hδ
  have hhp {δ} (hδ : δ ∈ aleph1In N) : ZFSet.pair δ (apply h' δ) ∈ h' :=
    pair_apply_mem hhi ((dom_eq_of_isFunc hhf).symm ▸ hδ)
  obtain ⟨C, hC, hCc, hCl⟩ := exists_club_closed (M := N)
    (R := fun δ β ↦ ∃ k ∈ I, ZFSet.pair δ k ∈ h' ∧ k ∈ β ∧ ∀ l ∈ I, Bad k l → l ∈ β)
      (by zfdef [hBad]) fun δ hδ ↦ by
        obtain ⟨β, hβ, hb⟩ := h _ (hhm hδ)
        have hk := hIs (hhm hδ)
        rcases (ho.mem hβ).mem_trichotomous (ho.mem hk) with h | h | h
        · exact ⟨_, hlim _ hk, _, hhm hδ, hhp hδ, ZFSet.mem_insert _ _, fun l hl h' ↦
            ZFSet.mem_insert_of_mem _ ((ho.mem hk).isTransitive.mem_trans (hb l hl h') h)⟩
        · exact ⟨_, hlim _ hk, _, hhm hδ, hhp hδ, ZFSet.mem_insert _ _, fun l hl h' ↦
            ZFSet.mem_insert_of_mem _ (h ▸ hb l hl h')⟩
        · exact ⟨β, hβ, _, hhm hδ, hhp hδ, h, hb⟩
  have hclosed {δ ε} (hε : ε ∈ C) (hδε : δ ∈ ε) :
      apply h' δ ∈ ε ∧ ∀ l ∈ I, Bad (apply h' δ) l → l ∈ ε := by
    obtain ⟨β, hβ, -, β', hβ', k, -, hk, h2, h3⟩ := (hCl ε hε).2 δ hδε
    have hεt := (ho.mem (hCc.1 hε)).isTransitive
    obtain rfl := apply_eq_of_mem hhi hk
    have hb := hεt.mem_trans hβ' hβ
    exact ⟨hεt.mem_trans h2 hb, fun l hl h ↦ hεt.mem_trans (h3 l hl h) hb⟩
  refine ⟨ZFSet.sep (fun k ↦ ∃ δ ∈ C, ZFSet.pair δ k ∈ h') I, sep_mem_of_definable (by zfdef) hI,
    ZFSet.sep_subset, fun γ hγ ↦ ?_, fun k hk l hl hkl hb ↦ ?_⟩
  · obtain ⟨h1, h2⟩ := isClubIn_above hγ
    obtain ⟨δ, -, hδ⟩ := (isStationaryIn_aleph1 (M := N)).2 _ (inter_mem hC h1)
      (isClubIn_inter hC h1 hCc h2)
    obtain ⟨hδC, hδ⟩ := ZFSet.mem_inter.mp hδ
    obtain ⟨hδ, hγδ⟩ := ZFSet.mem_sep.mp hδ
    exact ⟨_, ZFSet.mem_sep.mpr ⟨hhm hδ, δ, hδC, hhp hδ⟩,
      (ho.mem (hIs (hhm hδ))).isTransitive.mem_trans hγδ (hhs δ hδ)⟩
  · obtain ⟨-, δ, hδ, hk⟩ := ZFSet.mem_sep.mp hk
    obtain ⟨hlI, ε, hε, hl⟩ := ZFSet.mem_sep.mp hl
    obtain rfl := apply_eq_of_mem hhi hk
    obtain rfl := apply_eq_of_mem hhi hl
    rcases (ho.mem (hCc.1 hδ)).mem_trichotomous (ho.mem (hCc.1 hε)) with h | h | h
    · exact ZFSet.mem_asymm (hhs ε (hCc.1 hε)) ((hclosed hε h).2 _ hlI hb)
    · subst h
      exact ZFSet.mem_irrefl _ hkl
    · exact ZFSet.mem_asymm hkl ((ho.mem (hIs (hhm (hCc.1 hδ)))).isTransitive.mem_trans
        (hclosed hδ h).1 (hhs δ (hCc.1 hδ)))

/-- The triples `(k, x, n)` in `g` describe finite blocks of countable ordinals with indices `k` in
`I`, where `x` has the number `n` in its block. Each block lies below all later ones. -/
structure IsBlocks (N : Set ZFSet.{u}) [TransitiveModel N] (I g : ZFSet.{u}) (m : ℕ) : Prop where
  mem : I ∈ N
  sub : I ⊆ aleph1In N
  cofinal : IsCofinalAleph1In N I
  num_mem : g ∈ N
  num_sub : g ⊆ ZFSet.prod (aleph1In N) (ZFSet.prod (aleph1In N) ZFSet.omega)
  finite : ∀ k ∈ I, {z | ZFSet.pair k z ∈ g}.Finite
  order : ∀ k ∈ I, ∀ l ∈ I, k ∈ l → ∀ x y n n', Tr g k x n → Tr g l y n' → x ∈ y
  bound : ∀ k ∈ I, ∀ x n, Tr g k x n → ∃ i < m, n = zfNat i
  inj : ∀ k ∈ I, ∀ x y n, Tr g k x n → Tr g k y n → x = y

theorem IsBlocks.mono (h : IsBlocks N I g m) {J : ZFSet.{u}} (hJ : J ∈ N) (hJI : J ⊆ I)
    (hJu : IsCofinalAleph1In N J) : IsBlocks N J g m where
  mem := hJ
  sub _ hx := h.sub (hJI hx)
  cofinal := hJu
  num_mem := h.num_mem
  num_sub := h.num_sub
  finite k hk := h.finite k (hJI hk)
  order k hk l hl := h.order k (hJI hk) l (hJI hl)
  bound k hk := h.bound k (hJI hk)
  inj k hk := h.inj k (hJI hk)

/-- Finite sets which depend on a countable ordinal can be numbered. -/
private theorem exists_numbers (hρ : ρ ∈ N) (hρs : ρ ⊆ ZFSet.prod (aleph1In N) (aleph1In N))
    (hK : K ∈ N) (hKs : K ⊆ aleph1In N) (hfin : ∀ k ∈ K, {x | ZFSet.pair k x ∈ ρ}.Finite) :
    ∃ g ∈ N, g ⊆ ZFSet.prod (aleph1In N) (ZFSet.prod (aleph1In N) ZFSet.omega) ∧
      ∀ k ∈ K, {z | ZFSet.pair k z ∈ g}.Finite ∧ (∀ x, ZFSet.pair k x ∈ ρ ↔ ∃ n, Tr g k x n) ∧
        ∀ x y n, Tr g k x n → Tr g k y n → x = y := by
  have hO := aleph1In_mem (M := N)
  have hw := omega_mem (M := N)
  have hW := prod_mem hO hw
  have hρO {k x} (h : ZFSet.pair k x ∈ ρ) := ZFSet.pair_mem_prod.mp (hρs h)
  have hPW := powersetIn_mem hW
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable hK hPW
    (P := fun k f ↦ (∀ x ∈ aleph1In N, ZFSet.pair k x ∈ ρ → ∃ n ∈ ZFSet.omega,
      ZFSet.pair x n ∈ f ∧ ∀ n' ∈ ZFSet.omega, ZFSet.pair x n' ∈ f → n' = n) ∧
        ∀ x ∈ aleph1In N, ∀ n ∈ ZFSet.omega, ZFSet.pair x n ∈ f → ZFSet.pair k x ∈ ρ ∧
          ∀ y ∈ aleph1In N, ZFSet.pair y n ∈ f → x = y) (by zfdef) fun k hk ↦ by
      have hkN := trans hK hk
      have hs : ZFSet.sep (fun x ↦ ZFSet.pair k x ∈ ρ) (aleph1In N) ∈ N :=
        sep_mem_of_definable (by zfdef) hO
      obtain ⟨f, hf, hff, hfi⟩ := CccPrecaliber.isCountableIn_of_finite hs
        ((hfin k hk).subset fun x hx ↦ (ZFSet.mem_sep.mp hx).2)
      have hfm {x n} (h : ZFSet.pair x n ∈ f) :=
        ZFSet.mem_sep.mp (ZFSet.pair_mem_prod.mp (hff.1 h)).1
      refine ⟨f, (mem_powersetIn hW).mpr ⟨hf, fun z hz ↦ ?_⟩, fun x hx hxρ ↦ ?_,
        fun x hx n hn h ↦ ⟨(hfm h).2, fun y hy h' ↦ hfi x (ZFSet.mem_sep.mpr (hfm h)) y
          (ZFSet.mem_sep.mpr (hfm h')) n hn h h'⟩⟩
      · obtain ⟨x, hx, n, hn, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_sep.mp hx).1, hn⟩
      · obtain ⟨n, hn, h⟩ := hff.2 x (ZFSet.mem_sep.mpr ⟨hx, hxρ⟩)
        exact ⟨n, (ZFSet.pair_mem_prod.mp (hff.1 hn)).2, hn, fun n' _ h' ↦ h n' h'⟩
  have hFi := isFunction_of_isFunc hFf
  have hFm {k} (hk : k ∈ K) : ZFSet.pair k (apply F k) ∈ F :=
    pair_apply_mem hFi ((dom_eq_of_isFunc hFf).symm ▸ hk)
  let g := ZFSet.pairSep (fun k a ↦ ∃ f ∈ powersetIn N (ZFSet.prod (aleph1In N) ZFSet.omega),
    ZFSet.pair k f ∈ F ∧ a ∈ f) (aleph1In N) (ZFSet.prod (aleph1In N) ZFSet.omega)
  have hgm {k z} (hk : k ∈ K) : ZFSet.pair k z ∈ g ↔ z ∈ apply F k := by
    refine ZFSet.mem_pairSep.trans ⟨fun ⟨a, _, b, _, he, f, _, h, h'⟩ ↦ ?_, fun h ↦ ?_⟩
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact apply_eq_of_mem hFi h ▸ h'
    · have hm := apply_mem_codomain hFf hk
      exact ⟨k, hKs hk, z, ((mem_powersetIn hW).mp hm).2 h, rfl, _, hm, hFm hk, h⟩
  have hgO {k x n} (h : Tr g k x n) : x ∈ aleph1In N ∧ n ∈ ZFSet.omega := by
    obtain ⟨a, _, b, hb, he, -⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ZFSet.pair_mem_prod.mp hb
  refine ⟨g, pairSep_mem (by zfdef) hO hW, fun z hz ↦ ?_, fun k hk ↦ ?_⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · obtain ⟨h1, h2⟩ := hFs k hk
    refine ⟨((hfin k hk).image fun x ↦ ZFSet.pair x (Classical.epsilon fun n ↦
      n ∈ ZFSet.omega ∧ ZFSet.pair x n ∈ apply F k)).subset fun z hz ↦ ?_, fun x ↦
        ⟨fun hx ↦ ?_, fun ⟨n, h⟩ ↦ ?_⟩, fun x y n h h' ↦ ?_⟩
    · have hz' := (hgm hk).mp hz
      obtain ⟨x, hx, n, hn, rfl⟩ := ZFSet.mem_prod.mp
        (((mem_powersetIn hW).mp (apply_mem_codomain hFf hk)).2 hz')
      have hxρ := (h2 x hx n hn hz').1
      obtain ⟨n₀, -, -, hu⟩ := h1 x hx hxρ
      have he := Classical.epsilon_spec (p := fun n ↦ n ∈ ZFSet.omega ∧
        ZFSet.pair x n ∈ apply F k) ⟨n, hn, hz'⟩
      exact ⟨x, hxρ, congrArg (ZFSet.pair x) ((hu _ he.1 he.2).trans (hu n hn hz').symm)⟩
    · obtain ⟨n, -, h, -⟩ := h1 x (hρO hx).2 hx
      exact ⟨n, (hgm hk).mpr h⟩
    · exact (h2 x (hgO h).1 n (hgO h).2 ((hgm hk).mp h)).1
    · exact (h2 x (hgO h).1 n (hgO h).2 ((hgm hk).mp h)).2 y (hgO h').1 ((hgm hk).mp h')

/-- **Blocks.** An unbounded family of finite sets has an unbounded subfamily which consists of a
root and of blocks. -/
theorem exists_blocks (hρ : ρ ∈ N) (hρs : ρ ⊆ ZFSet.prod (aleph1In N) (aleph1In N)) (hK : K ∈ N)
    (hKs : K ⊆ aleph1In N) (hKu : IsCofinalAleph1In N K)
    (hfin : ∀ k ∈ K, {x | ZFSet.pair k x ∈ ρ}.Finite) :
    ∃ I r g : ZFSet.{u}, ∃ m : ℕ, I ⊆ K ∧
      (∀ k ∈ I, ∀ l ∈ I, ∀ x ∈ r, ZFSet.pair k x ∈ ρ → ZFSet.pair l x ∈ ρ) ∧
      (∀ k ∈ I, ∀ x, x ∉ r → ZFSet.pair k x ∈ ρ → ∃ n, Tr g k x n) ∧
      (∀ k ∈ I, ∀ x n, Tr g k x n → ZFSet.pair k x ∈ ρ) ∧ IsBlocks N I g m := by
  have hO := aleph1In_mem (M := N)
  have hw := omega_mem (M := N)
  have ho := isOrdinal_aleph1In (M := N)
  have h0 : ∅ ∈ aleph1In N := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  have hlim := (isLimitOrdinal_aleph1In (M := N)).2.2
  have hW := prod_mem hO hw
  have hρO {k x} (h : ZFSet.pair k x ∈ ρ) := ZFSet.pair_mem_prod.mp (hρs h)
  obtain ⟨g, hg, hgs, hgK⟩ := exists_numbers hρ hρs hK hKs hfin
  have hgO {k x n} (h : Tr g k x n) := (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hgs h)).2)
  have hgd : Definable3 N (Tr g) := by unfold Tr; zfdef
  obtain ⟨L, hL, hLK, hLu, r, hr, -, hr1, hr2⟩ := exists_deltaSystem hK hKs hKu hg hgs
    fun k hk ↦ (hgK k hk).1
  -- a common bound for the numbers
  obtain ⟨F, hF, hLF⟩ := hLu.exists_fibre hL (fun k hk ↦ hKs (hLK hk)) hw isCountableIn_omega
    (K := fun k F ↦ ∀ x ∈ aleph1In N, ∀ n ∈ ZFSet.omega, Tr g k x n → n ∈ F) (by zfdef [hgd])
      fun k hk ↦ by
        obtain ⟨F, hF, h⟩ := exists_bound_finite isOrdinal_omega ZFSet.omega_zero
          (fun n hn ↦ ⟨_, ZFSet.omega_succ hn, ZFSet.mem_insert _ _⟩)
          (T := {n | n ∈ ZFSet.omega ∧ ∃ x, Tr g k x n}) ((((hgK k (hLK hk)).1).image
            fun z ↦ Classical.epsilon fun n ↦ ∃ x, z = ZFSet.pair x n).subset (by
              rintro n ⟨-, x, hx⟩
              refine ⟨_, hx, ?_⟩
              obtain ⟨y, hy⟩ := Classical.epsilon_spec
                (p := fun n' ↦ ∃ y, ZFSet.pair x n = ZFSet.pair y n') ⟨n, x, rfl⟩
              exact (ZFSet.pair_inj.mp hy).2.symm)) fun n hn ↦ hn.1
        exact ⟨F, hF, fun x _ n hn hx ↦ h n ⟨hn, x, hx⟩⟩
  have hFN := trans hw hF
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hF
  set L₁ := ZFSet.sep (fun k ↦ ∀ x ∈ aleph1In N, ∀ n ∈ ZFSet.omega, Tr g k x n → n ∈ zfNat m) L
    with hL₁e
  have hL₁ : L₁ ∈ N := sep_mem_of_definable (by zfdef [hgd]) hL
  have hL₁L : L₁ ⊆ L := ZFSet.sep_subset
  have hL₁O : L₁ ⊆ aleph1In N := fun k hk ↦ hKs (hLK (hL₁L hk))
  obtain ⟨I, hI, hIL, hIu, hIs⟩ := exists_sparse hL₁ hL₁O hLF
    (Bad := fun k l ↦ ∃ x ∈ aleph1In N, ∃ y ∈ aleph1In N, ZFSet.pair k x ∈ ρ ∧
      ZFSet.pair l y ∈ ρ ∧ y ∉ r ∧ y ∉ x ∧ x ∉ y ∨ ZFSet.pair k x ∈ ρ ∧
        ZFSet.pair l y ∈ ρ ∧ y ∉ r ∧ y ∈ x) (by zfdef) fun k hk ↦ by
      obtain ⟨β, hβ, hb⟩ := exists_bound_finite ho h0 (fun γ hγ ↦ ⟨_, hlim γ hγ,
        ZFSet.mem_insert _ _⟩) (hfin k (hLK (hL₁L hk))) fun x hx ↦ (hρO hx).2
      have hβN := trans hO hβ
      let D := ZFSet.sep (fun l ↦ ∃ y ∈ β, y ∉ r ∧ ZFSet.pair l y ∈ ρ) L₁
      have hD : D ∈ N := sep_mem_of_definable (by zfdef) hL₁
      have hDc : IsCountableIn N D := SouslinPair.countable_of_relation hD hβN
        (isCountableIn_of_mem_aleph1In hβ) (R := fun k x ↦ x ∉ r ∧ ZFSet.pair k x ∈ ρ) (by zfdef)
          (fun k hk ↦ (ZFSet.mem_sep.mp hk).2) fun k hk l hl x _ h1 h2 ↦ by
            have hk := hL₁L (ZFSet.mem_sep.mp hk).1
            have hl := hL₁L (ZFSet.mem_sep.mp hl).1
            obtain ⟨n, hn⟩ := ((hgK k (hLK hk)).2.1 x).mp h1.2
            obtain ⟨n', hn'⟩ := ((hgK l (hLK hl)).2.1 x).mp h2.2
            by_contra hne
            exact h1.1 (hr1 k hk l hl hne x n n' hn hn')
      obtain ⟨γ, hγ, hc⟩ := exists_bound_of_isCountableIn_aleph1 hD
        (fun k hk ↦ hL₁O (ZFSet.mem_sep.mp hk).1) hDc
      refine ⟨γ, hγ, fun l hl ⟨x, hx, y, hy, h⟩ ↦ hc l (ZFSet.mem_sep.mpr ⟨hl, y, ?_⟩)⟩
      rcases h with ⟨h1, h2, h3, h4, h5⟩ | ⟨h1, h2, h3, h4⟩
      · rcases (ho.mem hx).mem_trichotomous (ho.mem hy) with h | rfl | h
        exacts [(h5 h).elim, ⟨hb x h1, h3, h2⟩, (h4 h).elim]
      · exact ⟨(ho.mem hβ).isTransitive.mem_trans h4 (hb x h1), h3, h2⟩
  have hIL' : I ⊆ L := fun k hk ↦ hL₁L (hIL hk)
  let g' := ZFSet.pairSep (fun k a ↦ ∃ x ∈ aleph1In N, ∃ n ∈ ZFSet.omega, a = ZFSet.pair x n ∧
    Tr g k x n ∧ x ∉ r) (aleph1In N) (ZFSet.prod (aleph1In N) ZFSet.omega)
  have hgm {k x n} : Tr g' k x n ↔ Tr g k x n ∧ x ∉ r := by
    refine ZFSet.mem_pairSep.trans ⟨fun ⟨a, _, b, _, he, x', _, n', _, hb, h⟩ ↦ ?_, fun h ↦ ?_⟩
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hb
      exact h
    · obtain ⟨hk, h'⟩ := ZFSet.pair_mem_prod.mp (hgs h.1)
      exact ⟨k, hk, _, h', rfl, x, (hgO h.1).1, n, (hgO h.1).2, rfl, h⟩
  have hsub : g' ⊆ g := fun z hz ↦ by
    obtain ⟨a, _, b, _, rfl, x, -, n, -, rfl, h, -⟩ := ZFSet.mem_pairSep.mp hz
    exact h
  refine ⟨I, r, g', m, fun k hk ↦ hLK (hIL' hk), fun k hk l hl x hx h ↦ ?_, fun k hk x hx h ↦ ?_,
    fun k hk x n h ↦ ((hgK k (hLK (hIL' hk))).2.1 x).mpr ⟨n, (hgm.mp h).1⟩, ⟨hI, fun k hk ↦
      hL₁O (hIL hk), hIu, pairSep_mem (by zfdef [hgd]) hO hW, fun z hz ↦ hgs (hsub hz),
        fun k hk ↦ ((hgK k (hLK (hIL' hk))).1).subset fun z hz ↦ hsub hz,
          fun k hk l hl hkl x y n n' h h' ↦ ?_, fun k hk x n h ↦ ?_, fun k hk x y n h h' ↦
            (hgK k (hLK (hIL' hk))).2.2 x y n (hgm.mp h).1 (hgm.mp h').1⟩⟩
  · obtain ⟨n, hn⟩ := ((hgK k (hLK (hIL' hk))).2.1 x).mp h
    exact ((hgK l (hLK (hIL' hl))).2.1 x).mpr ⟨n, hr2 k (hIL' hk) l (hIL' hl) x hx n hn⟩
  · obtain ⟨n, hn⟩ := ((hgK k (hLK (hIL' hk))).2.1 x).mp h
    exact ⟨n, hgm.mpr ⟨hn, hx⟩⟩
  · have h1 := ((hgK k (hLK (hIL' hk))).2.1 x).mpr ⟨n, (hgm.mp h).1⟩
    have h2 := ((hgK l (hLK (hIL' hl))).2.1 y).mpr ⟨n', (hgm.mp h').1⟩
    have hx := (hρO h1).2
    have hy := (hρO h2).2
    by_contra hxy
    refine hIs k hk l hl hkl ⟨x, hx, y, hy, ?_⟩
    by_cases hyx : y ∈ x
    exacts [.inr ⟨h1, h2, (hgm.mp h').2, hyx⟩, .inl ⟨h1, h2, (hgm.mp h').2, hyx, hxy⟩]
  · have h := (hgm.mp h).1
    obtain ⟨i, hi, he⟩ := mem_zfNat_nat_iff.mp
      ((ZFSet.mem_sep.mp (hIL hk)).2 x (hgO h).1 n (hgO h).2 h)
    exact ⟨i, hi, he⟩

/-! ### Traces -/

/-- The element with number `i` in the block `η` is below the element with number `j` in the
block `ξ`. -/
@[expose] def Below (N : Set ZFSet.{u}) [TransitiveModel N] (R g i j η ξ : ZFSet.{u}) : Prop :=
  ∃ x ∈ aleph1In N, ∃ y ∈ aleph1In N, Tr g η x i ∧ Tr g ξ y j ∧ ZFSet.pair x y ∈ R

/-- For each `γ` the blocks with index at least `γ` have countably many traces on the blocks with
index less than `γ`. -/
@[expose] def Few (N : Set ZFSet.{u}) [TransitiveModel N] (R g I i j : ZFSet.{u}) : Prop :=
  ∀ γ ∈ aleph1In N, ∃ E ∈ N, E ⊆ aleph1In N ∧ IsCountableIn N E ∧ ∀ ξ ∈ I, ξ ∉ γ → ∃ ξ₀ ∈ E,
    ∀ η ∈ I, η ∈ γ → (Below N R g i j η ξ ↔ Below N R g i j η ξ₀)

theorem Few.mono {i j J : ZFSet.{u}} (h : Few N R g I i j) (hJ : J ⊆ I) : Few N R g J i j :=
  fun γ hγ ↦ let ⟨E, hE, hEs, hEc, h⟩ := h γ hγ
    ⟨E, hE, hEs, hEc, fun ξ hξ hγξ ↦ (h ξ (hJ hξ) hγξ).imp fun _ h ↦
      ⟨h.1, fun η hη ↦ h.2 η (hJ hη)⟩⟩

theorem definable_below (hR : R ∈ N) (hg : g ∈ N) {i j : ZFSet.{u}} (hi : i ∈ N) (hj : j ∈ N) :
    Definable2 N (Below N R g i j) := by
  have hO := aleph1In_mem (M := N)
  unfold Below Tr
  zfdef

/-- One pair of numbers. -/
private theorem IsBlocks.exists_few_pair (h : IsBlocks N I g m) (hR : IsTreeOrder N R)
    (hRm : R ∈ N) {i j : ZFSet.{u}} (hi : i ∈ ZFSet.omega) (hj : j ∈ ZFSet.omega) :
    ∃ J ∈ N, J ⊆ I ∧ IsCofinalAleph1In N J ∧ Few N R g J i j := by
  have hO := aleph1In_mem (M := N)
  have hw := omega_mem (M := N)
  have ho := isOrdinal_aleph1In (M := N)
  have hI := h.mem
  have hij := definable_below hRm h.num_mem (trans hw hi) (trans hw hj)
  have hii := definable_below hRm h.num_mem (trans hw hi) (trans hw hi)
  have hle {γ η ξ} (hξ : ξ ∈ I) (hγ : γ ∈ aleph1In N) (hγξ : ξ ∉ γ) (hη : η ∈ γ) : η ∈ ξ := by
    rcases (ho.mem (h.sub hξ)).mem_trichotomous (ho.mem hγ) with h' | h' | h'
    exacts [(hγξ h').elim, h' ▸ hη, (ho.mem (h.sub hξ)).isTransitive.mem_trans hη h']
  by_cases hs : ∃ J ∈ N, J ⊆ I ∧ IsCofinalAleph1In N J ∧
      ∀ η ∈ J, ∀ ξ ∈ J, η ∈ ξ → ¬ Below N R g i j η ξ
  · obtain ⟨J, hJ, hJI, hJu, hJs⟩ := hs
    refine ⟨J, hJ, hJI, hJu, fun γ hγ ↦ ?_⟩
    obtain ⟨ξ₀, hξ₀, hγξ₀⟩ := hJu γ hγ
    have hN := trans hJ hξ₀
    refine ⟨{ξ₀}, singleton_mem hN, fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ h.sub (hJI hξ₀),
      CccPrecaliber.isCountableIn_of_finite (singleton_mem hN) ((Set.finite_singleton ξ₀).subset
        fun x hx ↦ ZFSet.mem_singleton.mp hx), fun ξ hξ hγξ ↦ ⟨ξ₀, ZFSet.mem_singleton.mpr rfl,
          fun η hη hηγ ↦ iff_of_false (hJs η hη ξ hξ (hle (hJI hξ) hγ hγξ hηγ)) (hJs η hη ξ₀ hξ₀
            ((ho.mem (h.sub (hJI hξ₀))).isTransitive.mem_trans hηγ hγξ₀))⟩⟩
  refine ⟨I, hI, fun _ h ↦ h, h.cofinal, fun γ hγ ↦ ?_⟩
  have hγN := trans hO hγ
  let Same (ξ ξ' : ZFSet.{u}) : Prop :=
    ∀ η ∈ I, η ∈ γ → (Below N R g i j η ξ ↔ Below N R g i j η ξ')
  have hSame : Definable2 N Same := by zfdef [hij]
  let E := ZFSet.sep (fun ξ ↦ ξ ∉ γ ∧ ∀ ξ' ∈ I, ξ' ∉ γ → ξ' ∈ ξ → ¬ Same ξ' ξ) I
  have hE : E ∈ N := sep_mem_of_definable (by zfdef [hSame]) hI
  have hEI : E ⊆ I := ZFSet.sep_subset
  have hEO : E ⊆ aleph1In N := fun _ hx ↦ h.sub (hEI hx)
  have hEu {ξ ξ'} (hξ : ξ ∈ E) (hξ' : ξ' ∈ E) (hS : Same ξ ξ') : ξ = ξ' := by
    obtain ⟨h1, h2, h3⟩ := ZFSet.mem_sep.mp hξ
    obtain ⟨h1', h2', h3'⟩ := ZFSet.mem_sep.mp hξ'
    rcases (ho.mem (h.sub h1)).mem_trichotomous (ho.mem (h.sub h1')) with h' | h' | h'
    · exact (h3' ξ h1 h2 h' hS).elim
    · exact h'
    · exact (h3 ξ' h1' h2' h' fun η hη hηγ ↦ (hS η hη hηγ).symm).elim
  refine ⟨E, hE, hEO, ?_, fun ξ hξ hγξ ↦ ?_⟩
  swap
  · obtain ⟨ξ₀, ⟨h1, h2, h3⟩, hmin⟩ := ZFSet.mem_wf.has_min
      {ξ' | ξ' ∈ I ∧ ξ' ∉ γ ∧ Same ξ ξ'} ⟨ξ, hξ, hγξ, fun _ _ _ ↦ Iff.rfl⟩
    exact ⟨ξ₀, ZFSet.mem_sep.mpr ⟨h1, h2, fun ξ' h1' h2' hlt hS ↦ hmin ξ' ⟨h1', h2',
      fun η hη hηγ ↦ (h3 η hη hηγ).trans (hS η hη hηγ).symm⟩ hlt⟩, h3⟩
  by_contra hc
  obtain ⟨Z, hZ, hZE, hZu, hZs⟩ := exists_sparse hE hEO (isCofinal_of_uncountable hE hEO hc)
    (Bad := fun ξ ξ' ↦ ∀ η ∈ I, η ∈ γ → (Below N R g i j η ξ' ↔ Below N R g i i η ξ))
      (by zfdef [hij, hii]) fun ξ hξ ↦ by
        by_cases hb : ∃ ξ' ∈ E, ∀ η ∈ I, η ∈ γ → (Below N R g i j η ξ' ↔ Below N R g i i η ξ)
        · obtain ⟨ξ', hξ', hb⟩ := hb
          refine ⟨_, (isLimitOrdinal_aleph1In (M := N)).2.2 ξ' (hEO hξ'), fun l hl hl' ↦ ?_⟩
          rw [hEu hl hξ' fun η hη hηγ ↦ (hl' η hη hηγ).trans (hb η hη hηγ).symm]
          exact ZFSet.mem_insert _ _
        · exact ⟨ξ, hEO hξ, fun l hl hl' ↦ (hb ⟨l, hl, hl'⟩).elim⟩
  refine hs ⟨Z, hZ, fun _ hx ↦ hEI (hZE hx), hZu, fun ζ hζ ξ hξ hlt hb ↦
    hZs ζ hζ ξ hξ hlt fun η hη hηγ ↦ ?_⟩
  have hζI := hEI (hZE hζ)
  have hξI := hEI (hZE hξ)
  have hηζ := hle hζI hγ (ZFSet.mem_sep.mp (hZE hζ)).2.1 hηγ
  obtain ⟨x, hx, y, hy, h1, h2, h3⟩ := hb
  constructor
  · rintro ⟨z, hz, y', -, h4, h5, h6⟩
    obtain rfl := h.inj ξ hξI _ _ _ h2 h5
    exact ⟨z, hz, x, hx, h4, h1, hR.pred z x y h6 h3 (h.order η hη ζ hζI hηζ _ _ _ _ h4 h1)⟩
  · rintro ⟨z, hz, x', -, h4, h5, h6⟩
    obtain rfl := h.inj ζ hζI _ _ _ h1 h5
    exact ⟨z, hz, y, hy, h4, h2, hR.trans z x y h6 h3⟩

/-- **Few traces.** The family has an unbounded subfamily with countably many traces for all pairs
of numbers. -/
theorem IsBlocks.exists_few (h : IsBlocks N I g m) (hR : IsTreeOrder N R) (hRm : R ∈ N) :
    ∃ J ⊆ I, IsBlocks N J g m ∧ ∀ i < m, ∀ j < m, Few N R g J (zfNat i) (zfNat j) := by
  have key (l : List (ℕ × ℕ)) : ∃ J ⊆ I, IsBlocks N J g m ∧
      ∀ p ∈ l, Few N R g J (zfNat p.1) (zfNat p.2) := by
    induction l with
    | nil => exact ⟨I, fun _ h ↦ h, h, by simp⟩
    | cons p l ih =>
      obtain ⟨J, hJI, hJ, hf⟩ := ih
      obtain ⟨J', hJ', hJJ, hJu, hf'⟩ := hJ.exists_few_pair hR hRm (zfNat_mem_omega p.1)
        (zfNat_mem_omega p.2)
      refine ⟨J', fun _ h ↦ hJI (hJJ h), hJ.mono hJ' hJJ hJu, fun q hq ↦ ?_⟩
      rcases List.mem_cons.mp hq with rfl | hq
      exacts [hf', (hf q hq).mono hJJ]
  obtain ⟨J, hJI, hJ, hf⟩ := key (List.range m ×ˢ List.range m)
  exact ⟨J, hJI, hJ, fun i hi j hj ↦ hf (i, j) (List.mem_product.mpr
    ⟨List.mem_range.mpr hi, List.mem_range.mpr hj⟩)⟩

assert_standard_axioms exists_blocks
assert_standard_axioms IsBlocks.exists_few

end TopologyByExample.Forcing.PnRows
