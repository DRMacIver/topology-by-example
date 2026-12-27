/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HigmanCores.FirstPass
public import TopologyByExample.Theorems.HigmanCores.Pass02
public import TopologyByExample.Theorems.HigmanCores.Pass03
public import TopologyByExample.Theorems.HigmanCores.Pass04
public import TopologyByExample.Theorems.HigmanCores.Pass05
public import TopologyByExample.Theorems.HigmanCores.Pass06
public import TopologyByExample.Theorems.HigmanCores.Pass07
public import TopologyByExample.Theorems.HigmanCores.Pass08
public import TopologyByExample.Theorems.HigmanCores.Pass09
public import TopologyByExample.Theorems.HigmanCores.Pass10
public import TopologyByExample.Theorems.HigmanCores.Pass11
public import TopologyByExample.Theorems.HigmanCores.Pass12
public import TopologyByExample.Theorems.HigmanCores.Pass13
public import TopologyByExample.Theorems.HigmanCores.Pass14
public import TopologyByExample.Theorems.HigmanCores.Pass15

/-!
# The two possible patterns of image restrictions

Split according to whether vertex 268 goes to the first Higman
order or its attaching circle. Propagation in the two cases gives the
two final sets of image restrictions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HigmanCores

open MapSearch Arc

private theorem jointly {f : ℕ → ℕ} (hf : diagram.Valid f)
    (hd : diagram.Allows (state 0) f) : diagram.Allows (state 15) f := by
  apply pass15 hf
  apply pass14 hf
  apply pass13 hf
  apply pass12 hf
  apply pass11 hf
  apply pass10 hf
  apply pass09 hf
  apply pass08 hf
  apply pass07 hf
  apply pass06 hf
  apply pass05 hf
  apply pass04 hf
  apply pass03 hf
  apply pass02 hf
  exact first_pass hf hd

private def leftMask : ℕ := 0x10034100000000400000000c300000c7

private def leftSteps : List Frame.Block :=
  [
    (4, [
      0x6864090c80a19004311f8623d0c45e188b43115862290c44e188943020401ff,
      0x19104321e864390c86a190c43216864290c84a19084320e864190c82a1904432,
      0xed139ce273544e6789db9129e6253bc4a72894d71299a252843226864490c88a,
      0x5a7a8b50515a022b3ec56748ace315b762941c52818a4f9149d629384527889c,
      0x123d37c7a6d8f4d11ea322f4545e878bcfd179ee2f6f45a8d8b51716a1a2d3fc,
      0x60dc081b4103481068010cc00a223f42c7e6e8fcd91f9a63f7147ab88f5131ea,
      0x79d60b3842679844ef069c9053940a6b804cc82198b92817050218403e058720,
      0x4824df039b6033444e8d8951710a1907434327f854f50ea0e1b40c2e7c418f90,
      0x771406e2b8a3f3747e698f9c451b8a3d36c7a688f23eb9945708f2e22344c3e8,
      0xffffe7fffffc0049ba3d374126d8220869410d0370246d038d2031a00704b8a0,
      0xff8dc091b811374120937c106d410d137c7a6d8f4d11e7fe5f7fffffffdfffff,
      0x99ba3f3647e698fbff2fbfffffffeffffffffff3fffffe0024db1fb8a3c00200,
      0x6d040da079b609041ba07362086])]

private def rightSteps : List Frame.Block :=
  [
    (5, [
      0xfc7221eb994570872e0e4285731f9ba3f5c47a688f4a10c47e188f43021401ff,
      0x1f6dc3ed887a4f0f48e1e72946e5875c90eb3e1d6643926872450e951c880390,
      0xaee4951c92a333019360126bbe4d7649afd915f922bb6455fc02bc805cb0fb92,
      0xf6bd7e60327c024f7c49efd91df923be64731b966072cb6e5961ca80b94fd72c,
      0x6cae6795ccc2c1cc54360a866152c880d8101afe015e402bf77d78ecb25fb60b,
      0xe1d8bc445927cb24ed60a22bd3e57a76af4e7319b663398c06c180cf2d9ce573,
      0x3409287c250ec4a5f294bb5036da06cf409b08133110641f0c83b180882f0f85,
      0xd4661a8c435205d242bb38ca68694aba885771194dcf2939b109462329b9e077,
      0xb71e1b20b8e414cc82979052520c364371c869890d27214761a8e4351b86a350,
      0x88424892151303126060498b093159242b8c21b164362a86c510d8c5c717b8e2,
      0x7221ed84399872150d82a19854999a699800019a0000000061e0000638181b8a,
      0x34c7ce228e191eb8a3d37c7a6d8f4d11e47d7328ae11e5c21850ae61f5c43a50,
      0x31a0050443204864050c8021904b8a0771406e2824df041b70c8fdc51f9ba3f,
      0x937c106d9be09374126d8220869410d0348106e048de001b8103681c69018d0,
      0x81748694abb88d7510949cc88afd105e1cc542fca85e15021c01ff1b81237022,
      0x6c650d8c21b174362c86c550d8a21a8ec351c86a370d46a1a8cc351886a42bb4,
      0x74364c86c950d9221b234364486c850d9021b1f4363c86c750d8e21b1b436348,
      0x8a563148462b290d5f21a62434b4869390dc720ace4157482999052f20a4a412,
      0xd8d5571aa9a354fc6a9a8d54519a82334ec66948cd2319b7e3151c62a18c5391,
      0xb52c76e18e56f1cad63958472a98e5491cab2375546ea78dd3d1ba6e377046aa,
      0x6924212457920ae2314c3e270684c0c093161242a264515b476b48ed631daa23,
      0x6354e2129c8b52b14a424771c62e38bdc715b8e4b59c8eae42d5d18a662f4bc5,
      0x85727ade4d5ac92b0905531ea924556c86ab8fd4c8529a374fc669a8ed471ca8,
      0xc6097a66114c4229784216af42d5c8424d084915e472b88e4c0c497179262b24,
      0x4149483fe6fbfffffffefffffffff9ffffff8e012989021098260624c0c2314c,
      0x6a16aec364171c82ae90005803fe4c0c49818531088c5331825d084953320a5e,
      0x4294c84a72a68d539184861a8d435188])]

set_option maxRecDepth 6000 in
-- Normalize the two short propagation paths after splitting the domain.
theorem dichotomy {f : ℕ → ℕ} (hf : diagram.Valid f) (hd : diagram.Allows (state 0) f) :
    diagram.Allows (state 16) f ∨ diagram.Allows (state 17) f := by
  have h := jointly hf hd
  by_cases e : leftMask.testBit (f 268) = true
  · left
    exact (h.narrow 268 leftMask fun _ ↦ e).transfer hf leftSteps (by decide +kernel)
  right
  have he : ∀ _ : 268 < diagram.n, (diff (full diagram.m) leftMask).testBit (f 268) = true := by
    intro hi
    rw [testBit_diff, testBit_full, decide_eq_true (hf.lt _ hi), Bool.true_and]
    rw [Bool.eq_false_iff.mpr e, Bool.not_false]
  exact (h.narrow 268 _ he).transfer hf rightSteps (by decide +kernel)

end TopologyByExample.FinitePoset.HigmanCores
