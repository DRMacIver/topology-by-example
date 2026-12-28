/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomEscape.Decide
public import TopologyByExample.Forcing.RandomEscape.Projections
public import TopologyByExample.Forcing.RandomEscape.Requirements
public import TopologyByExample.Forcing.RandomEscape.Successor
import TopologyByExample.Forcing.RandomEscape.Covers

/-!
# Meeting invariant predense relations with prescribed bits

Consider the finite support iteration of random forcing, and a relation between inputs, answers and
conditions which does not change when the first bit of a reserved real is complemented. The relation
is met at late inputs with a prescribed value of the bits up to the answer (`marks`), if every stage
is reserved for a bounded set of inputs only.

The proof is by induction on the initial segments of the iteration. At a limit stage, project the
relation to an earlier stage, and decide the remaining bits one at a time; if a bit has the wrong
value, complement it, which preserves the answer and the bits already obtained. At a successor
stage, pass the inputs which use the new stage.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomEscape

open TransitiveModel CohenSymmetry

variable {M : CTM.{u}} {b : Book M} {d : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}
  {α β γ I U V m k w r q o : ZFSet.{u}}

/-- Every stage is used only at a bounded set of inputs. -/
def Sparse (d : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}) : Prop :=
  ∀ β : ZFSet.{u}, ∀ N ∈ ZFSet.omega, ∃ L ∈ ZFSet.omega, N ⊆ L ∧
    ∀ m ∈ ZFSet.omega, L ⊆ m → ∀ i ∈ ZFSet.omega, d m i ≠ β

/-- If no reserved stage is used at two different inputs, then every stage is used only at a bounded
set of inputs. -/
theorem Separated.sparse (hd : Separated d) : Sparse d := by
  intro β N hN
  by_cases h : ∃ n ∈ ZFSet.omega, ∃ j ∈ ZFSet.omega, d n j = β
  · obtain ⟨n, hn, j, hj, he⟩ := h
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp hN
    obtain ⟨t, rfl⟩ := mem_omega_iff.mp hn
    refine ⟨_, zfNat_mem_omega (max a (t + 1)), zfNat_subset_iff.mpr (le_max_left _ _), ?_⟩
    intro m hm hLm i hi he'
    have htm := hLm (zfNat_mem_iff.mpr (le_max_right a (t + 1)))
    exact ZFSet.mem_irrefl m ((hd m hm _ hn i hi j hj (he'.trans he.symm)).symm ▸ htm)
  exact ⟨N, hN, fun _ hx ↦ hx, fun m hm _ i hi he ↦ h ⟨m, hm, i, hi, he⟩⟩

/-- The order of the iteration is transitive. -/
theorem Book.transitive (b : Book M) {x y z : ZFSet.{u}} (h : ZFSet.pair x y ∈ b.order)
    (h' : ZFSet.pair y z ∈ b.order) : ZFSet.pair x z ∈ b.order :=
  (b.poset (ZFSet.mem_insert _ _)).le_trans h h'

/-- The changed coordinate exchanges the two tags. -/
private theorem links_tag (c : Change M) (h : BitSpec c.toBook I) {v : ZFSet.{u}}
    (hv : v ∈ zfNat 2) (ho : o ∈ zfNat 2) (hne : v ≠ o) :
    c.Links (tag I c.atStage v) (tag I c.atStage o) := by
  rcases mem_zfNat_two.mp hv with rfl | rfl <;> rcases mem_zfNat_two.mp ho with rfl | rfl
  · exact (hne rfl).elim
  · exact c.tag_flip h
  · exact (c.tag_flip h).symm
  · exact (hne rfl).elim

/-- An answer witnessed below a fixed condition, with the prescribed bits up to a cutoff. -/
private def PartialMark (b : Book M) (o : ZFSet.{u})
    (d : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}) (I α U w m k L : ZFSet.{u}) : Prop :=
  ∃ r ∈ fsDomain M.carrier α, ZFSet.pair (ZFSet.pair m k) r ∈ U ∧
    ∃ q ∈ fsDomain M.carrier α, ZFSet.pair q w ∈ b.order ∧ ZFSet.pair q r ∈ b.order ∧
      ∀ i ∈ L, d m i ∈ α → ZFSet.pair q (tag I (d m i) o) ∈ b.order

private theorem more {L i : ZFSet.{u}}
    (ho : o ∈ zfNat 2) (h : Bits b I) (ha : Stage M α) (hg : Stage M γ)
    (hw : w ∈ fsDomain M.carrier γ)
    (hinv : Invariant b d α U) (hm : m ∈ ZFSet.omega) (hk : k ∈ ZFSet.omega)
    (hi : i ∈ ZFSet.omega) (hi' : i ∈ insert k k) (hz : Marks b I o d γ m k w)
    (hprev : PartialMark b o d I α U w m k L) : PartialMark b o d I α U w m k (insert i L) := by
  obtain ⟨r, hr, hrU, q, hq, hwq, hrq, hold⟩ := hprev
  by_cases hd : d m i ∈ α
  · by_cases hdg : d m i ∈ γ
    · refine ⟨r, hr, hrU, q, hq, hwq, hrq, fun j hj hjd ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp hj with rfl | hj
      · exact b.transitive hwq (hz _ hi' hdg)
      exact hold j hj hjd
    obtain ⟨v, hv, t, ht, htq, htv⟩ := h.decide ha hd hq
    have htw := b.transitive htq hwq
    have htr := b.transitive htq hrq
    by_cases hvo : v = o
    · subst hvo
      refine ⟨r, hr, hrU, t, ht, htw, htr, fun j hj hjd ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp hj with rfl | hj
      · exact htv
      exact b.transitive htq (hold j hj hjd)
    let c : Change M := ⟨b, d m i, ha.sub hd⟩
    obtain ⟨r', hr', hlr⟩ := c.total ha r hr
    obtain ⟨t', ht', hlt⟩ := c.total ha t ht
    refine ⟨r', hr', hinv m hm i hi hd c rfl rfl m hm k hk r hr r' hlr hrU, t', ht',
      c.le hlt (c.fixes_before hg hdg hw) htw, c.le hlt hlr htr, fun j hj hjd ↦ ?_⟩
    by_cases he : d m j = d m i
    · rw [he]
      exact c.le hlt (links_tag c h.spec hv ho hvo) htv
    rcases ZFSet.mem_insert_iff.mp hj with rfl | hj
    · exact (he rfl).elim
    exact c.le hlt (c.tag_fixed h.spec (ha.sub hjd) he ho)
      (b.transitive htq (hold j hj hjd))
  refine ⟨r, hr, hrU, q, hq, hwq, hrq, fun j hj hjd ↦ ?_⟩
  rcases ZFSet.mem_insert_iff.mp hj with rfl | hj
  · exact (hd hjd).elim
  exact hold j hj hjd

private theorem mark_tail (ho : o ∈ zfNat 2) (h : Bits b I) (ha : Stage M α) (hg : Stage M γ)
    (hw : w ∈ fsDomain M.carrier γ) (hinv : Invariant b d α U)
    (hm : m ∈ ZFSet.omega) (hk : k ∈ ZFSet.omega) (hz : Marks b I o d γ m k w)
    (hr : r ∈ fsDomain M.carrier α) (hrU : ZFSet.pair (ZFSet.pair m k) r ∈ U)
    (hq : q ∈ fsDomain M.carrier α) (hwq : ZFSet.pair q w ∈ b.order)
    (hrq : ZFSet.pair q r ∈ b.order) :
    ∃ t ∈ fsDomain M.carrier α, ZFSet.pair (ZFSet.pair m k) t ∈ U ∧
      ∃ v ∈ fsDomain M.carrier α, ZFSet.pair v w ∈ b.order ∧ ZFSet.pair v t ∈ b.order ∧
        Marks b I o d α m k v := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk
  have aux : ∀ j ≤ n + 1, PartialMark b o d I α U w m (zfNat n) (zfNat j) := by
    intro j
    induction j with
    | zero =>
      exact fun _ ↦ ⟨r, hr, hrU, q, hq, hwq, hrq, fun i hi ↦ (ZFSet.notMem_empty i hi).elim⟩
    | succ j ih =>
      intro hj
      exact more ho h ha hg hw hinv hm hk (zfNat_mem_omega j)
        (show zfNat j ∈ zfNat (n + 1) from zfNat_mem_iff.mpr hj) hz
        (ih (Nat.le_of_succ_le hj))
  exact aux _ le_rfl

/-- The induction statement for one initial segment. -/
def MarksAt (b : Book M) (I o : ZFSet.{u}) (d : ZFSet.{u} → ZFSet.{u} → ZFSet.{u})
    (α : ZFSet.{u}) : Prop :=
  ∀ V ∈ M.carrier, Predense M.carrier b.order α V → Invariant b d α V →
    Hits M.carrier b.order α V (Marks b I o d α)

/-- The projection of an invariant relation to an earlier stage is invariant. -/
theorem invariant_proj (ha : Stage M α) (hg : γ ∈ α) (h : Invariant b d α U)
    (he : ∀ m ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, ∀ v ∈ fsDomain M.carrier γ,
      ZFSet.pair (ZFSet.pair m k) v ∈ V ↔
        ∃ r ∈ fsDomain M.carrier α, ZFSet.pair (ZFSet.pair m k) r ∈ U ∧
          ZFSet.pair v (restrict r γ) ∈ b.order) : Invariant b d γ V := by
  intro n hn i hi hd c hb hc m hm k hk p hp q hl hpV
  subst b
  have hg' := ha.earlier hg
  obtain ⟨r, hr, hrU, hpr⟩ := (he m hm k hk p hp).mp hpV
  obtain ⟨r', hr', hl'⟩ := c.total ha r hr
  exact (he m hm k hk q (hl.stage hg' hp)).mpr ⟨r', hr',
    h n hn i hi (ha.ord.isTransitive _ hg hd) c rfl hc m hm k hk r hr r' hl' hrU,
    c.le hl (hl'.restrict_to hg') hpr⟩

private theorem marks_limit (ho : o ∈ zfNat 2) (h : Bits b I) (ha : Stage M α) (hne : α ≠ ∅)
    (hlim : ∀ γ ∈ α, insert γ γ ∈ α) (ih : ∀ γ ∈ α, MarksAt b I o d γ) : MarksAt b I o d α := by
  intro U hu hp hinv p hpα N hN
  have hp' := (mem_fsDomain_iff_dom_subset ha.mem aleph2In_mem ha.sub).mp hpα
  obtain ⟨γ, hg, hs⟩ := exists_bound_finite_subset_limit ha.ord hne hlim hp'.2
    ((mem_fsDomain ha.mem).mp hpα).2.2.2
  have hg' := ha.earlier hg
  have hsub := ha.ord.isTransitive _ hg
  have hpg := (mem_fsDomain_iff_dom_subset hg'.mem aleph2In_mem hg'.sub).mpr ⟨hp'.1, hs⟩
  obtain ⟨V, hv, hpred, he⟩ := exists_projection b ha hg hu hp
  obtain ⟨m, hm, hnm, k, hk, v, hvg, hvV, w, hw, hwp, hwv, hz⟩ :=
    ih γ hg V hv hpred (invariant_proj ha hg hinv he) p hpg N hN
  obtain ⟨r, hr, hrU, hvr⟩ := (he m hm k hk v hvg).mp hvV
  have hwr := (mem_fsIterLe_iff_aleph2 hg'.sub hg'.mem hw
    (restrict_mem_fsDomain ha.mem hg'.mem hsub hr)).mpr (b.transitive hwv hvr)
  obtain ⟨hq, _, hqw, hqr⟩ := fsIter_compat_of_le_restrict ha hg' hsub hr hw hwr
  have hwα := fsDomain_mono hg'.mem ha.mem hsub hw
  have hl := (mem_fsIterLe_iff_aleph2 ha.sub ha.mem hq hwα).mp hqw
  have hl' := (mem_fsIterLe_iff_aleph2 ha.sub ha.mem hq hr).mp hqr
  obtain ⟨t, ht, htU, u, hu, huw, hut, hz'⟩ :=
    mark_tail ho h ha hg' hw hinv hm hk hz hr hrU hq hl hl'
  exact ⟨m, hm, hnm, k, hk, t, ht, htU, u, hu, b.transitive huw hwp, hut, hz'⟩

/-- Lift the requirements to a successor stage by passing the possible
input using its last coordinate. -/
private theorem marks_next (hβ : β ∈ aleph2In M.carrier) (hd : Sparse d)
    (ih : ∀ V ∈ M.carrier, Predense M.carrier b.order β V → Invariant b d β V →
      Hits M.carrier b.order β V (Marks b I o d β))
    (hu : U ∈ M.carrier) (hp : Predense M.carrier b.order (insert β β) U)
    (hinv : Invariant b d (insert β β) U) :
    Hits M.carrier b.order (insert β β) U (Marks b I o d (insert β β)) := by
  let C (m K w : ZFSet.{u}) := Marks b I o d β m K w ∧ ∀ i ∈ ZFSet.omega, d m i ≠ β
  refine hits_succ M (C := C) b.book_mem b.func b.e_mem b.stage hβ hu ?_ ?_
  · rintro m _ K hK k hk w _ q _ hqw ⟨hz, hlate⟩ i hi hdi
    have hiK : i ∈ K := by
      rcases ZFSet.mem_insert_iff.mp hi with rfl | h
      · exact hk
      exact (isOrdinal_omega.mem hK).isTransitive _ hk h
    have hiω := isOrdinal_omega.isTransitive _ hK hiK
    have hiβ := (ZFSet.mem_insert_iff.mp hdi).resolve_left (hlate i hiω)
    have hwt := hz i (ZFSet.mem_insert_of_mem _ hiK) hiβ
    exact (fsIterLe_preorder_and_restrict (M := M.carrier) (book := b.book) _
      (ZFSet.mem_insert _ _)).2.1 _ _ _ hqw hwt
  intro s hs
  obtain ⟨V, hV, hpV, hiff⟩ := exists_succ_projection b hβ hu hp hs
  have hIV : Invariant b d β V := by
    intro n hn i hi hdi c hcb hcn m hm k hk p hpm q hl hmem
    have hq := hl.stage (ZFSet.mem_insert_of_mem _ hβ) hpm
    have hcov := (hiff m hm k hk p hpm).mp hmem
    have hr := hinv n hn i hi (ZFSet.mem_insert_of_mem _ hdi) c hcb hcn m hm
    apply (hiff m hm k hk q hq).mpr
    subst b
    exact c.succ_covers hβ (hcn.symm ▸ hdi) hl hr hk hcov
  refine ⟨V, fun m hm k hk w hw ↦ (hiff m hm k hk w hw).mp, ?_⟩
  intro p hpm N hN
  obtain ⟨L, hL, hNL, hlate⟩ := hd β N hN
  obtain ⟨m, hm, hLm, k, hk, r, hr, hmem, q, hq, hqp, hqr, hz⟩ :=
    ih V hV hpV hIV p hpm L hL
  exact ⟨m, hm, fun _ hx ↦ hLm (hNL hx), k, hk, r, hr, hmem, q, hq, hqp, hqr, hz,
    hlate m hm hLm⟩

/-- At each initial segment, every invariant predense relation can be met at arbitrarily late
inputs with the prescribed value of the required bits. -/
theorem marks (ho : o ∈ zfNat 2) (h : Bits b I) (hd : Sparse d)
    (ha : Stage M α) : MarksAt b I o d α := by
  revert ha
  refine ZFSet.mem_wf.induction (C := fun α ↦ Stage M α → MarksAt b I o d α) α
    fun α ih ha ↦ ?_
  by_cases hne : α = ∅
  · subst α
    intro U _ hp _ p hpp N hn
    obtain ⟨k, hk, r, hr, hrU, q, hq, hqp, hqr⟩ := hp N hn p hpp
    exact ⟨N, hn, fun _ h ↦ h, k, hk, r, hr, hrU, q, hq, hqp, hqr,
      fun _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  by_cases hl : ∀ β ∈ α, insert β β ∈ α
  · exact marks_limit ho h ha hne hl (fun β hβ ↦ ih β hβ (ha.earlier hβ))
  push Not at hl
  obtain ⟨β, hβ, hn⟩ := hl
  have he : insert β β = α := by
    rcases (ZFSet.isOrdinal_succ (ha.ord.mem hβ)).mem_trichotomous ha.ord with he | he | he
    · exact (hn he).elim
    · exact he
    rcases ZFSet.mem_insert_iff.mp he with rfl | he
    · exact (ZFSet.mem_irrefl _ hβ).elim
    exact (ZFSet.mem_irrefl _ (ha.ord.isTransitive _ hβ he)).elim
  subst α
  exact fun _ ↦ marks_next (ha.sub hβ) hd (ih β hβ (ha.earlier hβ))

/-- At each initial segment, every invariant predense relation can be met at arbitrarily late inputs
with zeros as the required bits, if no reserved stage is used at two different inputs. -/
theorem hits (h : Bits b I) (hd : Separated d) (ha : Stage M α) : MarksAt b I (zfNat 0) d α :=
  marks (mem_zfNat_two.mpr (.inl rfl)) h hd.sparse ha

end TopologyByExample.Forcing.RandomEscape
