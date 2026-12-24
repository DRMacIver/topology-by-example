/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.PairLimitFuse

/-!
# Simultaneous multi-segment fusion and `limit_answers` for `PairIter`

Mirroring `CapturePure/{Spanning,Fuse,Limit}.lean` for pattern-guided
extra-vertex iterations `PairIter C B f δ`:

1. `PairIter.span_family`: under `Safe`, given a ground sequence `Afn` of
   maximal antichains of `K_n.augmented` along `H : Cuts M.carrier i δ x` and a
   countable `X ⊆ C.κ \ i`, a single ground condition `y ∈ C.tails i` below
   `s` covers `X` and simultaneously spans every `ran (apply Afn n)`.
2. `PairIter.PairMixing.fuse`: fuses an `ω`-sequence of propagating events
   along `H` into a single matching condition `(a, p) ∈ K.poset.P` extending
   `(a, u)` with `X ⊆ dom p`.
3. `PairIter.PairMixing.limit_answers`: at any limit ordinal `δ`, if every
   proper segment satisfies `Answers`, then `Answers I K` holds for every
   proper prefix `I = K.stage i hi`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CapturePatterns CaptureEvents CaptureVertices CaptureStart
open CaptureIteration CaptureIteration.Plan CaptureTheta

variable {M : CTM.{u}} {C : Plan M.carrier true} {B : ForcingPoset M.carrier}
  {i j k δ f p q r a b u v w s t T E F X A x : ZFSet.{u}} {G : Set ZFSet.{u}}
  {e : ZFSet.{u} → ZFSet.{u}}

namespace PairIter

/-! ### 1. Helpers and definability -/

private theorem tails_sub_of_sub {lo hi : ZFSet.{u}} (hlo : lo ∈ M.carrier) (hhi : hi ∈ M.carrier)
    (hsub : lo ⊆ hi) {w' : ZFSet.{u}} (hw' : w' ∈ C.tails hi) : w' ∈ C.tails lo := by
  have hp : w' ∈ (C.sys.tail hhi).P := hw'
  exact show w' ∈ (C.sys.tail hlo).P from
    System.mem_poset.mpr ⟨(System.mem_poset.mp hp).1, fun l hl ↦
      ZFSet.mem_sdiff.mpr ⟨(ZFSet.mem_sdiff.mp ((System.mem_poset.mp hp).2 hl)).1,
        fun hll ↦ (ZFSet.mem_sdiff.mp ((System.mem_poset.mp hp).2 hl)).2 (hsub hll)⟩⟩

private theorem restrict_idemp_sub {lo hi : ZFSet.{u}} (h : lo ⊆ hi) (u' : ZFSet.{u}) :
    restrict (restrict u' hi) lo = restrict u' lo := by
  ext z; simp only [mem_restrict]
  exact ⟨fun ⟨⟨hz, _⟩, l, hl, y', he⟩ ↦ ⟨hz, l, hl, y', he⟩,
    fun ⟨hz, l, hl, y', he⟩ ↦ ⟨⟨hz, l, h hl, y', he⟩, l, hl, y', he⟩⟩

private theorem def_matches_gen (C : Plan M.carrier true) :
    Def4 M.carrier fun lo hi w' v' ↦
      CaptureIteration.Plan.Matches lo hi w' v' C.indices := by
  have h : Def4 M.carrier fun lo hi w' v' ↦
      ∀ z ∈ M.carrier, (z ∈ guide v' C.indices ∧ ∃ l ∈ hi, l ∉ lo ∧ ∃ y' ∈ M.carrier,
        z = ZFSet.pair l y') → z ∈ w' := by
    bookdef [guideOn_def C.indices_mem, guideOn_internal C.indices_mem]
  refine h.of_iff fun ρ hρ ↦ ?_
  have hgm := guideOn_internal C.indices_mem (ρ 3) (hρ 3)
  have hrm := restrict_mem hgm (sdiff_mem (hρ 1) (hρ 0))
  constructor
  · intro hall z hz
    obtain ⟨hzg, l, hl, y', he⟩ := mem_restrict.mp hz
    obtain ⟨hl1, hl2⟩ := ZFSet.mem_sdiff.mp hl
    exact hall z (TransitiveModel.trans hrm hz) ⟨hzg, l, hl1, hl2, y',
      TransitiveModel.trans (ran_mem hgm) (mem_ran.mpr ⟨l, he ▸ hzg⟩), he⟩
  · intro hsub' z _ ⟨hzg, l, hl1, hl2, y', _, he⟩
    exact hsub' (mem_restrict.mpr ⟨hzg, l, ZFSet.mem_sdiff.mpr ⟨hl1, hl2⟩, y', he⟩)

private theorem def_augLe_res (C : Plan M.carrier true) (B : ForcingPoset M.carrier)
    (hf : f ∈ M.carrier) :
    Def4 M.carrier fun lo p' c v' ↦
      augLe C B f lo (ZFSet.pair p' ∅) (ZFSet.pair (ZFSet.pair c (restrict v' lo)) ∅) := by
  have _ : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem M.carrier
  have h : Def4 M.carrier fun lo p' c v' ↦
      ∃ rr ∈ M.carrier, (∀ z ∈ M.carrier, z ∈ rr ↔
        z ∈ v' ∧ ∃ l ∈ lo, ∃ y' ∈ M.carrier, z = ZFSet.pair l y') ∧
      augLe C B f lo (ZFSet.pair p' ∅) (ZFSet.pair (ZFSet.pair c rr) ∅) := by
    bookdef [def_augLe hf]
  refine h.of_iff fun ρ hρ ↦ ?_
  have hrm := restrict_mem (hρ 3) (hρ 0)
  have hiff : ∀ rr ∈ M.carrier,
      (∀ z ∈ M.carrier, z ∈ rr ↔ z ∈ ρ 3 ∧ ∃ l ∈ ρ 0, ∃ y' ∈ M.carrier, z = ZFSet.pair l y') ↔
      rr = restrict (ρ 3) (ρ 0) := fun rr hrr ↦ by
    constructor
    · intro hall; refine ZFSet.ext fun z ↦ ?_
      by_cases hz : z ∈ M.carrier
      · refine (hall z hz).trans ?_; rw [mem_restrict]
        exact and_congr_right fun hzv ↦ exists_congr fun l ↦ and_congr_right fun _ ↦
          exists_congr fun y' ↦ ⟨fun ⟨_, he⟩ ↦ he, fun he ↦
            ⟨TransitiveModel.trans (ran_mem (hρ 3)) (mem_ran.mpr ⟨l, he ▸ hzv⟩), he⟩⟩
      · exact ⟨fun hx ↦ (hz (TransitiveModel.trans hrr hx)).elim,
          fun hx ↦ (hz (TransitiveModel.trans hrm hx)).elim⟩
    · intro he z _; rw [he, mem_restrict]
      exact and_congr_right fun hzv ↦ exists_congr fun l ↦ and_congr_right fun _ ↦
        exists_congr fun y' ↦ ⟨fun he' ↦
          ⟨TransitiveModel.trans (ran_mem (hρ 3)) (mem_ran.mpr ⟨l, he' ▸ hzv⟩), he'⟩,
          And.right⟩
  constructor
  · rintro ⟨rr, hrr, hri, hle⟩; rwa [← (hiff rr hrr).mp hri]
  · intro hle; exact ⟨restrict (ρ 3) (ρ 0), hrm, (hiff _ hrm).mpr rfl, hle⟩

private theorem def_pairLe_res (C : Plan M.carrier true) (B : ForcingPoset M.carrier)
    (hf : f ∈ M.carrier) :
    Def4 M.carrier fun lo b r' p₀ ↦
      augLe C B f lo (ZFSet.pair (ZFSet.pair b (restrict r' lo)) ∅) (ZFSet.pair p₀ ∅) := by
  have _ : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem M.carrier
  have h : Def4 M.carrier fun lo b r' p₀ ↦
      ∃ rr ∈ M.carrier, (∀ z ∈ M.carrier, z ∈ rr ↔
        z ∈ r' ∧ ∃ l ∈ lo, ∃ y' ∈ M.carrier, z = ZFSet.pair l y') ∧
      augLe C B f lo (ZFSet.pair (ZFSet.pair b rr) ∅) (ZFSet.pair p₀ ∅) := by
    bookdef [def_augLe hf]
  refine h.of_iff fun ρ hρ ↦ ?_
  have hrm := restrict_mem (hρ 2) (hρ 0)
  have hiff : ∀ rr ∈ M.carrier,
      (∀ z ∈ M.carrier, z ∈ rr ↔ z ∈ ρ 2 ∧ ∃ l ∈ ρ 0, ∃ y' ∈ M.carrier, z = ZFSet.pair l y') ↔
      rr = restrict (ρ 2) (ρ 0) := fun rr hrr ↦ by
    constructor
    · intro hall; refine ZFSet.ext fun z ↦ ?_
      by_cases hz : z ∈ M.carrier
      · refine (hall z hz).trans ?_; rw [mem_restrict]
        exact and_congr_right fun hzv ↦ exists_congr fun l ↦ and_congr_right fun _ ↦
          exists_congr fun y' ↦ ⟨fun ⟨_, he⟩ ↦ he, fun he ↦
            ⟨TransitiveModel.trans (ran_mem (hρ 2)) (mem_ran.mpr ⟨l, he ▸ hzv⟩), he⟩⟩
      · exact ⟨fun hx ↦ (hz (TransitiveModel.trans hrr hx)).elim,
          fun hx ↦ (hz (TransitiveModel.trans hrm hx)).elim⟩
    · intro he z _; rw [he, mem_restrict]
      exact and_congr_right fun hzv ↦ exists_congr fun l ↦ and_congr_right fun _ ↦
        exists_congr fun y' ↦ ⟨fun he' ↦
          ⟨TransitiveModel.trans (ran_mem (hρ 2)) (mem_ran.mpr ⟨l, he' ▸ hzv⟩), he'⟩,
          And.right⟩
  constructor
  · rintro ⟨rr, hrr, hri, hle⟩; rwa [← (hiff rr hrr).mp hri]
  · intro hle; exact ⟨restrict (ρ 2) (ρ 0), hrm, (hiff _ hrm).mpr rfl, hle⟩

private theorem def_rho_cut (hf : f ∈ M.carrier) (hT : T ∈ M.carrier) (hx : x ∈ M.carrier)
    (he_mem : ∀ n ∈ M.carrier, e n ∈ M.carrier)
    (he_def : Definable2 M.carrier fun y n ↦ y = e n) :
    Definable2 M.carrier fun P_r n ↦
      P_r = rho C B f (apply x n) (apply x (insert n n)) T (e (insert n n)) := by
  have h1 : Definable2 M.carrier fun y n ↦ y = apply x n := by
    have _ := hx; zfdef [apply_def (V := M.carrier), apply_internal (V := M.carrier)]
  have h2 : Definable2 M.carrier fun y n ↦ y = apply x (insert n n) := by
    have _ := hx
    zfdef [apply_def (V := M.carrier), apply_internal (V := M.carrier),
      next_def (V := M.carrier), next_mem (V := M.carrier)]
  have h3 : Definable2 M.carrier fun y n ↦ y = e (insert n n) := by
    zfdef [he_def, he_mem, next_def (V := M.carrier), next_mem (V := M.carrier)]
  have h1m : ∀ n ∈ M.carrier, apply x n ∈ M.carrier := fun _ hn ↦ apply_mem hx hn
  have h2m : ∀ n ∈ M.carrier, apply x (insert n n) ∈ M.carrier :=
    fun _ hn ↦ apply_mem hx (next_mem _ hn)
  have h3m : ∀ n ∈ M.carrier, e (insert n n) ∈ M.carrier :=
    fun _ hn ↦ he_mem _ (next_mem _ hn)
  have h : Definable2 M.carrier fun P_r n ↦
      ∃ lo ∈ M.carrier, lo = apply x n ∧
      ∃ hi ∈ M.carrier, hi = apply x (insert n n) ∧
      ∃ En ∈ M.carrier, En = e (insert n n) ∧
      P_r = rho C B f lo hi T En := by
    have _ := hT
    have hrho_e : Def4 M.carrier fun P_r lo hi En ↦
        P_r = rho C B f lo hi T En :=
      Def5.app (rho_def (C := C) (B := B) hf) (.var 0) (.var 1) (.var 2) (.const hT) (.var 3)
    have h5 : Definable2 M.carrier fun P_r n ↦
        ∃ lo ∈ M.carrier, lo = apply x n ∧
        ∃ hi ∈ M.carrier, hi = apply x (insert n n) ∧
        ∃ En ∈ M.carrier, En = e (insert n n) ∧
        (fun a b c d ↦ a = rho C B f b c T d) P_r lo hi En := by
      unfold Definable2
      exact (DefinablePred.ex (DefinablePred.and (h1.reindex fun | 0 => 0 | _ => 2)
        (DefinablePred.ex (DefinablePred.and (h2.reindex fun | 0 => 0 | _ => 3)
          (DefinablePred.ex (DefinablePred.and (h3.reindex fun | 0 => 0 | _ => 4)
            (hrho_e.reindex fun | 0 => 3 | 1 => 2 | 2 => 1 | _ => 0))))))).of_iff
        fun _ _ ↦ Iff.rfl
    exact h5
  exact h.of_iff fun ρ hρ ↦ by
    have hn := hρ 1
    constructor
    · rintro ⟨_, _, rfl, _, _, rfl, _, _, rfl, he⟩; exact he
    · intro he
      exact ⟨apply x (ρ 1), h1m _ hn, rfl,
        apply x (insert (ρ 1) (ρ 1)), h2m _ hn, rfl,
        e (insert (ρ 1) (ρ 1)), h3m _ hn, rfl, he⟩

/-! ### 2. Simultaneous spanning of a countable sequence of antichains -/

set_option linter.longDeclaration false in
/-- Under `Safe`, one ground condition `y ∈ C.tails i` below a tail pattern `s`
covers a prescribed countable subset `X ⊆ C.κ \ i` and simultaneously spans
every maximal antichain in a countable family `Afn` along `H`. -/
theorem span_family {K : PairIter C B f δ} (I : PairIter C B f i)
    (H : Cuts M.carrier i δ x)
    (hSafeI : I.Safe) (hSafe : ∀ k, ∀ hk : k ∈ δ, (K.stage k hk).Safe)
    (hs : C.Pattern i s)
    {Afn : ZFSet.{u}} (hAfn_m : Afn ∈ M.carrier) (hAfn_fn : IsFunction Afn)
    (hAfn_dom : ZFSet.omega.{u} ⊆ dom Afn)
    (hAfn_max : ∀ n, ∀ hn : n ∈ ZFSet.omega.{u},
      (K.stage _ (H.inside n hn)).augmented.IsMaxAntichain (apply Afn n))
    (hX : X ∈ M.carrier) (hXsub : X ⊆ C.κ \ i) (hXcnt : IsCountableIn M.carrier X) :
    ∃ y ∈ (C.sys.tail I.mem).P, y ⊆ s ∧ X ⊆ dom y ∧
      ∀ n ∈ ZFSet.omega.{u}, Spans (ran (apply Afn n)) y := by
  have hH := hs.generic rfl I.mem
  let W := M.extend (C.sys.tail I.mem) hH
  have hfix : FixedCounts M.carrier W.carrier := by
    obtain ⟨N, hc, -, -, htN⟩ := hSafeI.prepared
    exact ⟨subset_genericExtension _ hH.one_mem,
      fun _ hG' ↦ (CaptureWide.fixed_middle hc (htN _ hH)
        (subset_genericExtension _ hH.one_mem)).old _ hG'⟩
  let s' := System.total hH
  have hs'W : s' ∈ W.carrier := System.total_mem hH
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h_allA_m : ZFSet.sUnion (ran Afn) ∈ M.carrier := sUnion_mem (ran_mem hAfn_m)
  let Bfn (n : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun z ↦ ∃ u' ∈ K.poset.P, ∃ w' ∈ C.tails i, z = ZFSet.pair u' w' ∧ w' ⊆ s')
      (apply Afn n)
  let B_all := ZFSet.sep (fun z ↦ ∃ n ∈ ZFSet.omega.{u},
      z ∈ apply Afn n ∧ ∃ u' ∈ K.poset.P, ∃ w' ∈ C.tails i, z = ZFSet.pair u' w' ∧ w' ⊆ s')
    (ZFSet.sUnion (ran Afn))
  have hBall_m : B_all ∈ W.carrier := by
    have _ := hfix.sub hAfn_m; have _ := hfix.sub K.poset.P_mem
    have _ := hfix.sub (C.tails_internal i I.mem); have _ := hs'W
    have _ := omega_mem (M := W.carrier)
    exact sep_mem_of_definable (by
      zfdef [CaptureVertices.def_app, CaptureVertices.app_mem]) (hfix.sub h_allA_m)
  have hBn_cnt : ∀ n, ∀ hn : n ∈ ZFSet.omega.{u}, IsCountableIn W.carrier (Bfn n) := by
    intro n hn
    have hlo_d := H.inside n hn
    let I_n := K.stage _ hlo_d
    have h_tail_sub : (C.sys.tail I_n.mem).P ⊆ (C.sys.tail I.mem).P :=
      fun _ hw ↦ tails_sub_of_sub I.mem I_n.mem (H.lower hn) hw
    have hHn : IsGeneric (C.sys.tail I_n.mem) (C.follows (apply x n) s) :=
      (hs.tail I.mem I_n.mem (H.lower hn)).generic rfl I_n.mem
    have hBn_eq : Bfn n = ZFSet.sep (fun z ↦ ∃ u' ∈ I_n.poset.P, ∃ w' ∈ (C.sys.tail I_n.mem).P,
        z = ZFSet.pair u' w' ∧ w' ⊆ s') (apply Afn n) := by
      ext z; simp only [Bfn, ZFSet.mem_sep]
      refine and_congr_right fun hz ↦ ?_
      have hzp := (hAfn_max n hn).1.1 hz
      obtain ⟨u', hu', w', hw', rfl⟩ := ZFSet.mem_prod.mp hzp
      constructor
      · rintro ⟨_, _, _, _, he, hws⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact ⟨u', hu', w', hw', rfl, hws⟩
      · rintro ⟨_, _, _, _, he, hws⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        obtain ⟨b', hb', r', hr', rfl⟩ := ZFSet.mem_prod.mp hu'
        exact ⟨ZFSet.pair b' r',
          ZFSet.pair_mem_prod.mpr ⟨hb', mem_pool.mpr ((mem_pool.mp hr').mono
            (K.ord.isTransitive _ hlo_d))⟩,
          w', h_tail_sub hw', rfl, hws⟩
    have hfix_n : FixedCounts M.carrier (M.extend (C.sys.tail I_n.mem) hHn).carrier := by
      obtain ⟨N, hc, -, -, htN⟩ := (hSafe _ hlo_d).prepared
      exact ⟨subset_genericExtension _ hHn.one_mem,
        fun _ hG' ↦ (CaptureWide.fixed_middle hc (htN _ hHn)
          (subset_genericExtension _ hHn.one_mem)).old _ hG'⟩
    have hBn_m' : Bfn n ∈ (M.extend (C.sys.tail I_n.mem) hHn).carrier := by
      have htot_eq : System.total hHn = restrict s' (C.κ \ apply x n) := by
        ext z; simp only [mem_restrict]
        constructor
        · intro hz
          obtain ⟨w', hw', hzw⟩ := ZFSet.mem_sUnion.mp hz
          rw [mem_genericSet hHn.subset] at hw'
          have hmem_w : w' ∈ (C.sys.tail I_n.mem).P := hw'.1
          obtain ⟨l, y', rfl⟩ := (C.sys.function (System.mem_poset.mp hmem_w).1).1 z hzw
          exact ⟨ZFSet.mem_sUnion.mpr ⟨w',
              (mem_genericSet hH.subset).mpr ⟨h_tail_sub hmem_w, hw'.2⟩, hzw⟩,
            l, (System.mem_poset.mp hmem_w).2 (mem_dom.mpr ⟨y', hzw⟩), y', rfl⟩
        · rintro ⟨hz, l, hl, y', he⟩
          obtain ⟨w', hw', hzw⟩ := ZFSet.mem_sUnion.mp hz
          rw [mem_genericSet hH.subset] at hw'
          have hzs : z ∈ s := hw'.2 hzw
          have hsub_s := (hs.tail I.mem I_n.mem (H.lower hn)).covers {l}
            (singleton_mem (TransitiveModel.trans (sdiff_mem C.sys.coords I_n.mem) hl))
            (fun _ h' ↦ (ZFSet.mem_singleton.mp h') ▸ hl)
            (isCountableIn_singleton (TransitiveModel.trans (sdiff_mem C.sys.coords I_n.mem) hl))
          obtain ⟨q', hq', hq's, hq'c⟩ := hsub_s
          obtain ⟨y'', hy''⟩ := mem_dom.mp (hq'c (ZFSet.mem_singleton.mpr rfl))
          have heq : y'' = y' := hs.fn.2 l y'' y' (hq's hy'') (he ▸ hzs)
          exact ZFSet.mem_sUnion.mpr ⟨q',
            (mem_genericSet hHn.subset).mpr ⟨hq', hq's⟩, he ▸ heq ▸ hy''⟩
      have _ := hfix_n.sub hAfn_m; have _ := hfix_n.sub I_n.poset.P_mem
      have _ := hfix_n.sub (C.sys.tail I_n.mem).P_mem
      have hres_m : restrict s' (C.κ \ apply x n) ∈ (M.extend (C.sys.tail I_n.mem) hHn).carrier :=
        htot_eq ▸ System.total_mem hHn
      have hseq : Bfn n = ZFSet.sep (fun z ↦ ∃ u' ∈ I_n.poset.P,
          ∃ w' ∈ (C.sys.tail I_n.mem).P, z = ZFSet.pair u' w' ∧
            w' ⊆ restrict s' (C.κ \ apply x n)) (apply Afn n) := by
        rw [hBn_eq]; ext z; simp only [ZFSet.mem_sep]
        refine and_congr_right fun _ ↦ exists_congr fun u' ↦ and_congr_right fun _ ↦
          exists_congr fun w' ↦ and_congr_right fun hw' ↦ and_congr_right fun _ ↦ ?_
        constructor
        · intro hsub w'' hw''
          obtain ⟨l, y', rfl⟩ := (C.sys.function (System.mem_poset.mp hw').1).1 w'' hw''
          exact pair_mem_restrict.mpr ⟨hsub hw'',
            (System.mem_poset.mp hw').2 (mem_dom.mpr ⟨y', hw''⟩)⟩
        · exact fun hsub w'' hw'' ↦ (mem_restrict.mp (hsub hw'')).1
      rw [hseq]
      exact sep_mem_of_definable (by zfdef)
        (apply_mem (hfix_n.sub hAfn_m) (TransitiveModel.trans omega_mem hn))
    have hBn_cnt_n : IsCountableIn (M.extend (C.sys.tail I_n.mem) hHn).carrier (Bfn n) := by
      let W_n := M.extend (C.sys.tail I_n.mem) hHn
      have hccc := (hSafe _ hlo_d).stays hHn
      let Proj := ZFSet.sep (fun u' ↦ ∃ w' ∈ (C.sys.tail I_n.mem).P,
        ZFSet.pair u' w' ∈ Bfn n) I_n.poset.P
      have hProj_m : Proj ∈ W_n.carrier := by
        have _ := hfix_n.sub (C.sys.tail I_n.mem).P_mem; have _ := hBn_m'
        exact sep_mem_of_definable (by zfdef) (hfix_n.sub I_n.poset.P_mem)
      have hProj_anti : (I_n.poset.lift hfix_n.sub).IsAntichain Proj := by
        refine ⟨ZFSet.sep_subset, fun u₁ hu₁ u₂ hu₂ hne ⟨u', hu', hu1, hu2⟩ ↦ ?_⟩
        obtain ⟨-, w₁, hw₁, hm₁⟩ := ZFSet.mem_sep.mp hu₁
        obtain ⟨-, w₂, hw₂, hm₂⟩ := ZFSet.mem_sep.mp hu₂
        rw [hBn_eq] at hm₁ hm₂
        obtain ⟨hm₁A, _, _, _, _, he₁, hws₁⟩ := ZFSet.mem_sep.mp hm₁
        obtain ⟨hm₂A, _, _, _, _, he₂, hws₂⟩ := ZFSet.mem_sep.mp hm₂
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₂
        obtain ⟨w', hw', hw1, hw2⟩ :=
          tail_compat_of_sub (System.total_function hH) hw₁ hw₂ hws₁ hws₂
        exact (hAfn_max n hn).1.2 _ hm₁A _ hm₂A (fun h ↦ hne (ZFSet.pair_inj.mp h).1)
          ⟨ZFSet.pair u' w', ZFSet.pair_mem_prod.mpr ⟨hu', hw'⟩,
            prodPoset_le_iff.mpr ⟨hu1, hw1⟩, prodPoset_le_iff.mpr ⟨hu2, hw2⟩⟩
      have hProj_cnt := hccc Proj hProj_m hProj_anti
      let fproj := ZFSet.pairSep (fun z u' ↦ ∃ w' ∈ (C.sys.tail I_n.mem).P,
        z = ZFSet.pair u' w') (Bfn n) Proj
      have hfp_m : fproj ∈ W_n.carrier := by
        have _ := hfix_n.sub (C.sys.tail I_n.mem).P_mem
        exact pairSep_mem (by zfdef) hBn_m' hProj_m
      have hfp_inj : IsInjection (Bfn n) Proj fproj := by
        refine ⟨⟨Filling.pairSep_subset, fun z hz ↦ ?_⟩, fun z₁ hz₁ z₂ hz₂ u' _ h₁ h₂ ↦ ?_⟩
        · rw [hBn_eq] at hz
          obtain ⟨_, u', hu', w', hw', rfl, _⟩ := ZFSet.mem_sep.mp hz
          rw [← hBn_eq] at hz
          exact ⟨u', Filling.pair_mem_pairSep.mpr
            ⟨hz, ZFSet.mem_sep.mpr ⟨hu', w', hw', hz⟩, w', hw', rfl⟩,
            fun u'' hu'' ↦
              (ZFSet.pair_inj.mp (Filling.pair_mem_pairSep.mp hu'').2.2.choose_spec.2).1.symm⟩
        · obtain ⟨_, _, _, _, he₁⟩ := Filling.pair_mem_pairSep.mp h₁
          obtain ⟨_, _, _, _, he₂⟩ := Filling.pair_mem_pairSep.mp h₂
          rw [hBn_eq] at hz₁ hz₂
          obtain ⟨hA₁, u₁, hu₁, w₁, hw₁, he₁', hws₁⟩ := ZFSet.mem_sep.mp hz₁
          obtain ⟨hA₂, u₂, _, w₂, hw₂, he₂', hws₂⟩ := ZFSet.mem_sep.mp hz₂
          rw [he₁'] at he₁ hA₁ ⊢; rw [he₂'] at he₂ hA₂ ⊢
          have heq12 : u₁ = u₂ := (ZFSet.pair_inj.mp he₁).1.trans (ZFSet.pair_inj.mp he₂).1.symm
          rw [← heq12] at hA₂ ⊢
          obtain ⟨w', hw', hw1, hw2⟩ :=
            tail_compat_of_sub (System.total_function hH) hw₁ hw₂ hws₁ hws₂
          by_contra hne
          exact (hAfn_max n hn).1.2 _ hA₁ _ hA₂ hne
            ⟨ZFSet.pair u₁ w', ZFSet.pair_mem_prod.mpr ⟨hu₁, hw'⟩,
              prodPoset_le_iff.mpr ⟨I_n.poset.le_refl _ hu₁, hw1⟩,
              prodPoset_le_iff.mpr ⟨I_n.poset.le_refl _ hu₁, hw2⟩⟩
      exact isCountableIn_of_hasInjectionIn hBn_m' hProj_m ⟨fproj, hfp_m, hfp_inj⟩ hProj_cnt
    have hBnM : Bfn n ∈ M.carrier :=
      hfix_n.old (apply Afn n) (apply_mem hAfn_m (TransitiveModel.trans omega_mem hn))
        (Bfn n) hBn_m' ZFSet.sep_subset hBn_cnt_n
    exact hfix.up (hfix_n.down hBnM hBn_cnt_n)
  have hBall_cnt : IsCountableIn W.carrier B_all := by
    let Bsets := ZFSet.sep (fun b' ↦ ∃ n ∈ ZFSet.omega.{u}, b' = Bfn n)
      (powersetIn W.carrier (ZFSet.sUnion (ran Afn)))
    have hBs_m : Bsets ∈ W.carrier := by
      have _ := hfix.sub hAfn_m; have _ := hfix.sub K.poset.P_mem
      have _ := hfix.sub (C.tails_internal i I.mem); have _ := hs'W
      have hBdef : Definable2 W.carrier fun b' n ↦ b' = Bfn n := by
        have h : Definable2 W.carrier fun b' n ↦ ∀ z ∈ W.carrier, z ∈ b' ↔
            z ∈ apply Afn n ∧ ∃ u' ∈ K.poset.P, ∃ w' ∈ C.tails i,
              z = ZFSet.pair u' w' ∧ w' ⊆ s' := by
          zfdef [CaptureVertices.def_app, CaptureVertices.app_mem]
        exact h.of_iff fun ρ hρ ↦ by
          have hBm : Bfn (ρ 1) ∈ W.carrier :=
            sep_mem_of_definable (by zfdef) (apply_mem (hfix.sub hAfn_m) (hρ 1))
          dsimp only
          rw [internal_ext (hρ 0) hBm]
          exact forall₂_congr fun z _ ↦ iff_congr Iff.rfl (by simp only [Bfn, ZFSet.mem_sep])
      exact sep_mem_of_definable (by zfdef [hBdef]) (powersetIn_mem (hfix.sub h_allA_m))
    have hBs_cnt : IsCountableIn W.carrier Bsets := by
      let g := ZFSet.pairSep (fun n b' ↦ b' = Bfn n) ZFSet.omega.{u} Bsets
      have hgm : g ∈ W.carrier := by
        have _ := hfix.sub hAfn_m; have _ := hfix.sub K.poset.P_mem
        have _ := hfix.sub (C.tails_internal i I.mem); have _ := hs'W
        have hBdef : Definable2 W.carrier fun b' n ↦ b' = Bfn n := by
          have h : Definable2 W.carrier fun b' n ↦ ∀ z ∈ W.carrier, z ∈ b' ↔
              z ∈ apply Afn n ∧ ∃ u' ∈ K.poset.P, ∃ w' ∈ C.tails i,
                z = ZFSet.pair u' w' ∧ w' ⊆ s' := by
            zfdef [CaptureVertices.def_app, CaptureVertices.app_mem]
          exact h.of_iff fun ρ hρ ↦ by
            have hBm : Bfn (ρ 1) ∈ W.carrier :=
              sep_mem_of_definable (by zfdef) (apply_mem (hfix.sub hAfn_m) (hρ 1))
            dsimp only
            rw [internal_ext (hρ 0) hBm]
            exact forall₂_congr fun z _ ↦ iff_congr Iff.rfl (by simp only [Bfn, ZFSet.mem_sep])
        exact pairSep_mem (by zfdef [hBdef]) omega_mem hBs_m
      have hgf : ZFSet.IsFunc ZFSet.omega.{u} Bsets g := by
        refine ⟨Filling.pairSep_subset, fun n hn ↦ ?_⟩
        have hBm : Bfn n ∈ W.carrier := by
          have _ := hfix.sub hAfn_m; have _ := hfix.sub K.poset.P_mem
          have _ := hfix.sub (C.tails_internal i I.mem); have _ := hs'W
          exact sep_mem_of_definable (by zfdef)
            (apply_mem (hfix.sub hAfn_m) (TransitiveModel.trans omega_mem hn))
        have hBsub : Bfn n ⊆ ZFSet.sUnion (ran Afn) := fun z hz ↦
          ZFSet.mem_sUnion.mpr ⟨apply Afn n,
            mem_ran.mpr ⟨n, pair_apply_mem hAfn_fn (hAfn_dom hn)⟩, ZFSet.sep_subset hz⟩
        have hBin : Bfn n ∈ Bsets :=
          ZFSet.mem_sep.mpr ⟨(mem_powersetIn (hfix.sub h_allA_m)).mpr ⟨hBm, hBsub⟩, n, hn, rfl⟩
        exact ⟨Bfn n, Filling.pair_mem_pairSep.mpr ⟨hn, hBin, rfl⟩,
          fun _ h' ↦ (Filling.pair_mem_pairSep.mp h').2.2⟩
      have hgran : ran g = Bsets := ZFSet.ext fun b' ↦ by
        constructor
        · intro h'; obtain ⟨n, hn⟩ := mem_ran.mp h'; exact (ZFSet.pair_mem_prod.mp (hgf.1 hn)).2
        · intro h'
          obtain ⟨_, n, hn, rfl⟩ := ZFSet.mem_sep.mp h'
          exact mem_ran.mpr ⟨n, Filling.pair_mem_pairSep.mpr ⟨hn, h', rfl⟩⟩
      rw [← hgran]
      exact countable_range omega_mem isCountableIn_omega hgm hgf
    have hsu_cnt := isCountableIn_sUnion_of_isCountableIn hBs_m hBs_cnt fun b' hb' ↦ by
      obtain ⟨_, n, hn, rfl⟩ := ZFSet.mem_sep.mp hb'
      exact hBn_cnt n hn
    exact isCountableIn_of_subset hBall_m (sUnion_mem hBs_m) (fun z hz ↦ by
      obtain ⟨_, n, hn, hzn1, hzn2⟩ := ZFSet.mem_sep.mp hz
      have hzn : z ∈ Bfn n := ZFSet.mem_sep.mpr ⟨hzn1, hzn2⟩
      have hBm : Bfn n ∈ W.carrier := by
        have _ := hfix.sub hAfn_m; have _ := hfix.sub K.poset.P_mem
        have _ := hfix.sub (C.tails_internal i I.mem); have _ := hs'W
        exact sep_mem_of_definable (by zfdef)
          (apply_mem (hfix.sub hAfn_m) (TransitiveModel.trans omega_mem hn))
      have hBsub : Bfn n ⊆ ZFSet.sUnion (ran Afn) := fun w' hw' ↦
        ZFSet.mem_sUnion.mpr ⟨apply Afn n,
          mem_ran.mpr ⟨n, pair_apply_mem hAfn_fn (hAfn_dom hn)⟩, ZFSet.sep_subset hw'⟩
      exact ZFSet.mem_sUnion.mpr ⟨Bfn n,
        ZFSet.mem_sep.mpr ⟨(mem_powersetIn (hfix.sub h_allA_m)).mpr ⟨hBm, hBsub⟩, n, hn, rfl⟩,
        hzn⟩) hsu_cnt
  have hBM : B_all ∈ M.carrier := hfix.old _ h_allA_m B_all hBall_m ZFSet.sep_subset hBall_cnt
  have hBcntM : IsCountableIn M.carrier B_all := hfix.down hBM hBall_cnt
  have hr : ran B_all ⊆ (C.sys.tail I.mem).P := fun w' hw' ↦ by
    obtain ⟨u', hu'⟩ := mem_ran.mp hw'
    obtain ⟨_, n, hn, _, _, _, _, hw'm, he, _⟩ := ZFSet.mem_sep.mp hu'
    obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp he
    exact hw'm
  have hsup_m := support_mem (ran_mem hBM)
  have hsup_sub : support (ran B_all) ⊆ C.κ \ i := fun l hl ↦ by
    obtain ⟨_, hw', hl⟩ := mem_support.mp hl
    exact (System.mem_poset.mp (hr hw')).2 hl
  have hsup_cnt : IsCountableIn M.carrier (support (ran B_all)) :=
    hasInjectionIn_dom_sUnion omega_mem (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
      (ran_mem hBM) (ran_countable hBM hBcntM)
      (fun _ h ↦ C.sys.countable (System.mem_poset.mp (hr h)).1)
  have hUX_m := union_mem hX hsup_m
  have hUX_sub : X ∪ support (ran B_all) ⊆ C.κ \ i :=
    fun _ h' ↦ (ZFSet.mem_union.mp h').elim (hXsub ·) (hsup_sub ·)
  have hUX_cnt := isCountableIn_union hX hsup_m hXcnt hsup_cnt
  obtain ⟨q₁, hq₁, hq₁c⟩ := System.covers hH hUX_m
    (fun _ h' ↦ (ZFSet.mem_sdiff.mp (hUX_sub h')).1) hUX_sub hUX_cnt
  have _ := hAfn_m; have _ := ran_mem hBM
  have hd : Definable1 M.carrier fun t' ↦
      ∀ n ∈ ZFSet.omega.{u}, ∀ a ∈ M.carrier, a = apply Afn n →
        ∀ u' ∈ M.carrier, ∀ w' ∈ M.carrier, ZFSet.pair u' w' ∈ a →
          w' ⊆ t' → w' ∈ ran B_all := by
    zfdef [CaptureVertices.def_app, CaptureVertices.app_mem]
  obtain ⟨q₂, hq₂, hq₂'⟩ := eventually_below hH hd fun _ ht' n hn _ _ he u' _ w' _ hu' hws ↦ by
    rw [he] at hu'
    have hzp := (hAfn_max n hn).1.1 hu'
    obtain ⟨p', hp', w'', hw'', he2⟩ := ZFSet.mem_prod.mp hzp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he2
    obtain ⟨b', hb', r', hr', rfl⟩ := ZFSet.mem_prod.mp hp'
    have hw'i : w' ∈ C.tails i := tails_sub_of_sub I.mem (K.stage _ (H.inside n hn)).mem
      (H.lower hn) hw''
    have hBin : ZFSet.pair (ZFSet.pair b' r') w' ∈ B_all :=
      ZFSet.mem_sep.mpr ⟨ZFSet.mem_sUnion.mpr ⟨apply Afn n,
        mem_ran.mpr ⟨n, pair_apply_mem hAfn_fn (hAfn_dom hn)⟩, hu'⟩, n, hn, hu', ZFSet.pair b' r',
        ZFSet.pair_mem_prod.mpr ⟨hb', mem_pool.mpr ((mem_pool.mp hr').mono
          (K.ord.isTransitive _ (H.inside n hn)))⟩,
        w', hw'i, rfl, fun _ hx' ↦ System.sub_total hH ht' (hws hx')⟩
    exact mem_ran.mpr ⟨ZFSet.pair b' r', hBin⟩
  obtain ⟨y, hy, hy1, hy2⟩ := hH.directed hq₁ hq₂
  refine ⟨_, hy.1, hy.2, fun l hl ↦ ?_, fun n hn w' hw' hcomp ↦ ?_⟩
  · have := hq₁c (ZFSet.mem_union.mpr (.inl hl))
    obtain ⟨m, hm⟩ := mem_dom.mp this
    exact mem_dom.mpr ⟨m, (System.le_iff.mp hy1).2.2 hm⟩
  · obtain ⟨u', hu'⟩ := mem_ran.mp hw'
    have hzp := (hAfn_max n hn).1.1 hu'
    obtain ⟨p', hp', w'', hw'', he⟩ := ZFSet.mem_prod.mp hzp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    have hw'i : w' ∈ (C.sys.tail I.mem).P :=
      tails_sub_of_sub I.mem (K.stage _ (H.inside n hn)).mem (H.lower hn) hw''
    obtain ⟨v', hv', hvy, hvw⟩ := (System.compat_iff (hH.subset hy) hw'i).mpr hcomp
    have hB' := hq₂' v' hv' (hvy.trans hy2) n hn (apply Afn n)
      (apply_mem hAfn_m (TransitiveModel.trans omega_mem hn)) rfl
      u' (TransitiveModel.trans (K.stage _ (H.inside n hn)).poset.P_mem hp')
      w' (TransitiveModel.trans (C.sys.tail I.mem).P_mem hw'i)
      hu' (System.le_iff.mp hvw).2.2
    have hqy : q₁ ⊆ y := (System.le_iff.mp hy1).2.2
    have hwq : (C.sys.tail I.mem).Le q₁ w' :=
      System.le_of_compat (hH.subset hq₁) hw'i ⟨v', hv', hvy.trans hy1, hvw⟩
        (fun _ hk ↦ hq₁c (ZFSet.mem_union.mpr (.inr (mem_support.mpr ⟨w', hB', hk⟩))))
    exact fun _ h' ↦ hqy ((System.le_iff.mp hwq).2.2 h')

end PairIter

end TopologyByExample.Forcing.CaptureWideModels
